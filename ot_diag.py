#!/usr/bin/env python3
"""ot_diag.py — Octatrack Bridge diagnostics (read-only on the Octatrack unless you send).
    ports                                  list MIDI ports
    audio                                  Octatrack USB audio device + USB speed
    monitor <in-port> <secs> [log]         count/log everything received
    send <out-port> <ch 1-16> <cc> <val>   send ONE control change
    cc61 <in-port> <out-port> <ch> [log]   send CC 61 = 0 once, capture 4 s of replies
    virtual <name> [secs]                  virtual MIDI destination that logs what Live sends it
Needs the venv at ~/.claude/jobs/ba686aeb/tmp/midienv (mido + python-rtmidi)."""
import sys, time, subprocess, re
import mido
mido.set_backend('mido.backends.rtmidi')

def ports():
    print("IN :", mido.get_input_names()); print("OUT:", mido.get_output_names())

def audio():
    out = subprocess.run(["system_profiler", "SPAudioDataType"], capture_output=True, text=True).stdout
    blocks = re.split(r"\n(?=        \S)", out)
    hit = [b for b in blocks if "Octatrack" in b]
    print("Core Audio:", "\n".join(b.strip() for b in hit) if hit else "no Octatrack audio device")
    io = subprocess.run(["ioreg", "-p", "IOUSB", "-l"], capture_output=True, text=True).stdout
    m = re.search(r'"USB Product Name" = "Elektron Octatrack DPS-1"', io)
    if m:
        seg = io[max(0, m.start()-3000):m.start()+3000]
        sp = re.search(r'"USBSpeed" = (\d)', seg); link = re.search(r'"UsbLinkSpeed" = (\d+)', seg)
        names = {1: "low", 2: "full (12 Mb/s) -> 2-ch fallback", 3: "high (480 Mb/s)", 4: "super", 5: "super+"}
        print("USB:", names.get(int(sp.group(1)), sp.group(1)) if sp else "speed unknown", "| link", link.group(1) if link else "?")
    else:
        print("USB: Octatrack not enumerated")

def monitor(port, secs, log=None, quiet=False):
    counts = {}; f = open(log, "a") if log else None
    t0 = time.time()
    with mido.open_input(port) as p:
        while time.time() - t0 < secs:
            for m in p.iter_pending():
                key = m.type if m.type in ("clock", "active_sensing") else (
                    f"{m.type} ch{m.channel+1}" + (f" cc{m.control}" if m.type == "control_change" else "") if hasattr(m, "channel") else m.type)
                counts[key] = counts.get(key, 0) + 1
                if m.type not in ("clock", "active_sensing"):
                    line = f"{time.strftime('%H:%M:%S')} +{time.time()-t0:6.3f} {m}"
                    if f: f.write(line + "\n")
                    if not quiet: print(line)
            time.sleep(0.002)
    if f: f.close()
    print(f"-- {secs:.0f}s on '{port}':", counts if counts else "nothing received")
    return counts

def send(port, ch, cc, val):
    with mido.open_output(port) as o:
        o.send(mido.Message("control_change", channel=ch-1, control=cc, value=val))
    print(f"sent CC {cc} = {val} on ch {ch} -> '{port}'")

def cc61(inport, outport, ch, log=None):
    import threading
    res = {}
    def mon(): res["counts"] = monitor(inport, 4.5, log, quiet=False)
    th = threading.Thread(target=mon); th.start(); time.sleep(0.5)
    send(outport, ch, 61, 0); th.join()
    n = sum(v for k, v in res["counts"].items() if k.startswith("control_change"))
    print(f"CC 61=0 on ch {ch}: {n} control-change replies")

def virtual(name, secs=3600):
    print(f"virtual destination '{name}' open for {secs}s — in Live set MIDI To = '{name}'")
    with mido.open_input(name, virtual=True) as p:
        t0 = time.time()
        while time.time() - t0 < secs:
            for m in p.iter_pending():
                if m.type != "clock": print(f"{time.strftime('%H:%M:%S')} {m}", flush=True)
            time.sleep(0.002)

if __name__ == "__main__":
    a = sys.argv[1:]
    if not a: print(__doc__); sys.exit(0)
    c = a[0]
    if c == "ports": ports()
    elif c == "audio": audio()
    elif c == "monitor": monitor(a[1], float(a[2]), a[3] if len(a) > 3 else None)
    elif c == "send": send(a[1], int(a[2]), int(a[3]), int(a[4]))
    elif c == "cc61": cc61(a[1], a[2], int(a[3]), a[4] if len(a) > 4 else None)
    elif c == "virtual": virtual(a[1], float(a[2]) if len(a) > 2 else 3600)
    else: print(__doc__)
