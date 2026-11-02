#!/usr/bin/env python3
"""ot_monitor.py — live MIDI monitor for the Octatrack, with Octatrack-specific decoding and a
destination column resolved from this Mac's routing model (ot_routing.py).

    python3 ot_monitor.py                        watch the Octatrack port until Ctrl-C
    python3 ot_monitor.py --secs 10              watch for 10 s
    python3 ot_monitor.py --port "Deluge Port 1" watch another port
    python3 ot_monitor.py --all                  watch every input port at once
    python3 ot_monitor.py --raw                  do not aggregate MIDI Clock
    python3 ot_monitor.py --routing              print the routing model and exit
    python3 ot_monitor.py --log FILE             append every line to FILE

Each line is a signal path:  Octatrack -> Note C2 v100 ch10 -> Analog Rytm (hardware)  [configured]
The basis tag is never decoration: observed / configured / assumed / blocked / unknown, defined in
ot_routing.py. A MIDI message has no destination field and CoreMIDI cannot reveal what another app
sends to a port, so anything other than 'observed' is a reading of configuration, not a measurement.

Run it from the venv that has mido + python-rtmidi:
  ~/.claude/jobs/ba686aeb/tmp/midienv/bin/python ot_monitor.py
"""
import argparse, collections, sys, time
import mido
import ot_routing

mido.set_backend("mido.backends.rtmidi")
NOTE_NAMES = ["C", "C#", "D", "D#", "E", "F", "F#", "G", "G#", "A", "A#", "B"]

# Octatrack MKII OS 1.40C, manual Appendix C.7 (page-1 CCs are per machine/effect, so named by page+slot)
OT_CC = {7: "track LEVEL (rx only)", 8: "AMP BAL", 46: "track LEVEL", 47: "CUE level", 48: "CROSSFADER",
         49: "track MUTE", 50: "track SOLO", 51: "track CUE", 52: "track ARM", 53: "recorder ARM", 54: "all ARM",
         55: "SCENE A select", 56: "SCENE B select", 57: "pickup SRC AB lvl", 58: "pickup SRC CD lvl",
         59: "note-on (value=note)", 60: "note-off (value=note)", 61: "SEND REQUEST (dump)"}
for _i, _n in enumerate(("PLAYBACK", "AMP", "LFO", "FX1", "FX2")):
    for _s in range(6):
        OT_CC.setdefault(16 + _i * 6 + _s, f"{_n} slot {_s+1}")
for _t in range(8):
    OT_CC[112 + _t] = f"MIDI trk {_t+1} mute"
    OT_CC[120 + _t] = f"MIDI trk {_t+1} solo"

def ot_note_meaning(n):
    """STANDARD note map (Appendix C.1), the project's AUDIO NOTE IN setting."""
    if 24 <= n <= 31: return f"audio T{n-23} PLAY"
    if n == 33: return "sequencer STOP"
    if n == 34: return "sequencer START"
    if n == 35: return "sequencer RESTART"
    if 36 <= n <= 43: return f"audio T{n-35} sample TRIG"
    if 48 <= n <= 55: return f"MIDI T{n-47} play"
    if n == 60: return "combo rec"
    if n in (61, 62, 63): return {61: "INAB rec", 62: "INCD rec", 63: "SRC3 rec"}[n]
    if n == 64: return "pickup play/stop"
    if n == 65: return "multiply"
    if n == 66: return "mute active track"
    if n == 67: return "cue active track"
    if n in (68, 69): return "active track " + ("up" if n == 68 else "down")
    if n in (70, 71): return "toggle seq sync" + (" + start" if n == 71 else "")
    if 72 <= n <= 96: return f"chromatic pitch {n-84:+d}"
    return ""

def note_name(n):
    return f"{NOTE_NAMES[n % 12]}{n // 12 - 1}"

def describe(m):
    """-> (short, detail, channel or None, kind)"""
    t = m.type
    ch = (m.channel + 1) if hasattr(m, "channel") else None
    if t == "note_on" and m.velocity == 0: t = "note_off"
    if t in ("note_on", "note_off"):
        mean = ot_note_meaning(m.note)
        return (f"Note {note_name(m.note)}" + (" off" if t == "note_off" else f" v{m.velocity}"),
                f"note {m.note}" + (f" = {mean}" if mean else ""), ch, t)
    if t == "control_change":
        return (f"CC {m.control} = {m.value}", OT_CC.get(m.control, "unmapped on the OT"), ch, t)
    if t == "program_change":
        bank = "ABCDEFGHIJKLMNOP"[m.program // 16]
        return (f"Program Change {m.program}", f"pattern {bank}{m.program % 16 + 1} (add 128 after a bank-select MSB of 1)", ch, t)
    if t == "pitchwheel": return (f"Pitch bend {m.pitch}", "", ch, t)
    if t == "aftertouch": return (f"Aftertouch {m.value}", "", ch, t)
    if t == "polytouch": return (f"Poly touch {note_name(m.note)} {m.value}", "", ch, t)
    if t == "songpos": return (f"Song Position {m.pos}", "transport locate", None, "songpos")
    if t in ("start", "stop", "continue"): return (t.upper(), "transport command", None, t)
    if t == "clock": return ("MIDI Clock", "24 per quarter note", None, "clock")
    if t == "sysex": return (f"SysEx {len(m.data)+2} bytes", "", None, t)
    return (t, "", ch, t)

class Clock:
    """Aggregate clock into one line per second with an estimated tempo."""
    def __init__(self): self.n = 0; self.t0 = None; self.tlast = None; self.last_report = 0
    def tick(self, now):
        self.n += 1
        if self.t0 is None: self.t0 = now
        self.tlast = now
    def due(self, now):
        # need two ticks and a real span, else the tempo estimate is meaningless
        return self.n >= 2 and (self.tlast - self.t0) >= 0.4 and now - self.last_report >= 1.0
    def report(self, now):
        span = self.tlast - self.t0
        bpm = ((self.n - 1) / span) / 24 * 60 if span > 0 else 0.0
        line = f"MIDI Clock x{self.n} ({bpm:.1f} BPM est)"
        self.n = 0; self.t0 = None; self.tlast = None; self.last_report = now
        return line

def main():
    ap = argparse.ArgumentParser(add_help=True)
    ap.add_argument("--port", default=None); ap.add_argument("--all", action="store_true")
    ap.add_argument("--secs", type=float, default=None); ap.add_argument("--raw", action="store_true")
    ap.add_argument("--routing", action="store_true"); ap.add_argument("--log", default=None)
    a = ap.parse_args()

    model = ot_routing.parse_live_log()
    chanmap = ot_routing.load_chanmap()
    if a.routing:
        print(ot_routing.summary(model)); return 0

    ins = mido.get_input_names()
    if a.all: targets = ins
    elif a.port: targets = [p for p in ins if a.port.lower() in p.lower()]
    else: targets = [p for p in ins if "octatrack" in p.lower()]
    if not targets:
        print("No matching MIDI input. Available:"); [print("  " + p) for p in ins]
        print("\nIf the Octatrack is missing: connect it in NORMAL playing mode (not USB DISK MODE).")
        return 1

    print(ot_routing.summary(model)); print()
    print(f"watching: {', '.join(targets)}")
    print("basis: observed = we sent it | configured = from Live's matrix/plug-ins | assumed = routing.json | blocked = cannot arrive | unknown")
    print("-" * 118)
    logf = open(a.log, "a") if a.log else None
    counts = collections.Counter(); dest_cache = {}
    ports = [mido.open_input(p) for p in targets]
    clocks = {p: Clock() for p in targets}
    t0 = time.time()
    try:
        while a.secs is None or time.time() - t0 < a.secs:
            now = time.time()
            for p, port in zip(targets, ports):
                for m in port.iter_pending():
                    short, detail, ch, kind = describe(m)
                    counts[kind if kind != "clock" else "clock"] += 1
                    if kind == "clock" and not a.raw:
                        clocks[p].tick(now); continue
                    key = (kind, ch, p)
                    if key not in dest_cache:
                        dest_cache[key] = ot_routing.resolve(kind, ch, p, model, chanmap)
                    emit(p, short, detail, ch, dest_cache[key], logf)
                if not a.raw and clocks[p].due(now):
                    line = clocks[p].report(now)
                    key = ("clock", None, p)
                    if key not in dest_cache: dest_cache[key] = ot_routing.resolve("clock", None, p, model, chanmap)
                    emit(p, line, "24 per quarter note", None, dest_cache[key], logf)
            time.sleep(0.002)
    except KeyboardInterrupt:
        print("\n-- stopped")
    finally:
        for port in ports: port.close()
        if logf: logf.close()
    print("-" * 118)
    print("totals:", dict(counts) if counts else "nothing received")
    if not counts:
        print("The port is open but silent. The Octatrack sends clock only when CLOCK SEND is on,\n"
              "notes/CC only from its MIDI tracks or panel with AUDIO NOTE/CC OUT including EXT.")
    return 0

def emit(src, short, detail, ch, dests, logf):
    name = src.replace("Elektron ", "").replace(" DPS-1", "")
    chtxt = f" ch{ch}" if ch else ""
    best = dests[0] if dests else dict(device="?", basis="unknown", via="", why="")
    line = f"{time.strftime('%H:%M:%S')}  {name} -> {short}{chtxt} -> {best['device']}  [{best['basis']}]"
    pad = " " * 22
    print(line)
    if detail: print(f"{pad}{detail}")
    print(f"{pad}via {best['via']}  ({best['why']})")
    others = [d for d in dests[1:] if d["basis"] != "blocked"][:2]
    for d in others:
        print(f"{pad}or  {d['device']}  [{d['basis']}]  via {d['via']}")
    blk = [d for d in dests if d["basis"] == "blocked" and d is not best]
    for d in blk[:2]:
        print(f"{pad}not {d['device']}  [blocked]  {d['why']}")
    if logf:
        logf.write(line + "\n")

if __name__ == "__main__":
    sys.exit(main())
