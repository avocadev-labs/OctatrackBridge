#!/usr/bin/env python3
"""ot_routing.py — build a routing MODEL of this Mac so a MIDI monitor can say where a
message plausibly goes. Read-only: parses Ableton Live's own log, the running process list
and an optional user channel map. Changes no routing.

A MIDI message carries a channel and data but NO destination, and CoreMIDI gives no way to
observe what another application sends to a destination port. So a destination is never
"observed" unless WE sent it. Every answer carries its basis:

  observed    this tool sent it, so the port and channel are facts
  configured  read from Live's device matrix or a saved set
  assumed     from the user's channel map in routing.json
  blocked     configuration proves it CANNOT arrive this way
  unknown     nothing in the configuration decides it
"""
import json, pathlib, re, subprocess, time

LIVE_PREFS = pathlib.Path.home() / "Library/Preferences/Ableton"
CFG = pathlib.Path(__file__).resolve().parent / "routing.json"
REALTIME = ("clock", "start", "stop", "continue", "songpos")


def live_running():
    try:
        out = subprocess.run(["pgrep", "-fl", "Ableton Live"], capture_output=True, text=True).stdout
        return any("MacOS/Live" in l for l in out.splitlines())
    except Exception:
        return False


def newest_log():
    if not LIVE_PREFS.exists():
        return None
    logs = sorted(LIVE_PREFS.glob("Live */Log.txt"), key=lambda p: p.stat().st_mtime)
    return logs[-1] if logs else None


def _flags(line):
    g = lambda k: (re.search(rf'{k}=(true|false)', line) or [None, None])[1] == "true"
    name = (re.search(r'Name="([^"]*)"', line) or [None, ""])[1]
    return name, dict(track=g("Track"), sync=g("Sync"), remote=g("Remote"))


def parse_live_log(path=None):
    """Latest 'AMidiIO: Midi Devices:' block + loaded plugins + last loaded document."""
    path = pathlib.Path(path) if path else newest_log()
    model = dict(log=str(path) if path else None, when=None, inputs={}, outputs={}, plugins=[], document=None)
    if not path or not path.exists():
        return model
    txt = path.read_text(errors="replace")
    blocks = list(re.finditer(r"([0-9T:\-.]+): info: AMidiIO: Midi Devices:\s*\n((?:  Midi(?:In|Out)Device \[[^\]]*\]\s*\n)+)", txt))
    if blocks:
        b = blocks[-1]
        model["when"] = b.group(1)
        for line in b.group(2).splitlines():
            if "MidiInDevice" in line:
                n, f = _flags(line); model["inputs"][n] = f
            elif "MidiOutDevice" in line:
                n, f = _flags(line); model["outputs"][n] = f
    for m in re.finditer(r"VST3: plugin processor successfully loaded: ([^']*)'([^']*)' v([\d.]+)", txt):
        model["plugins"].append(dict(vendor=m.group(1).strip(), name=m.group(2), version=m.group(3)))
    docs = re.findall(r'Loading document "([^"]*)"', txt)
    if docs:
        model["document"] = docs[-1]
    return model


def load_chanmap():
    if CFG.exists():
        try:
            return json.loads(CFG.read_text())
        except Exception:
            return {}
    return {}


def port_alias(name, model):
    """Live writes 'Deluge (Port 1)' where CoreMIDI reports 'Deluge Port 1'."""
    if name in model["inputs"] or name in model["outputs"]:
        return name
    squash = lambda s: re.sub(r"[^a-z0-9]", "", s.lower())
    for cand in list(model["inputs"]) + list(model["outputs"]):
        if squash(cand) == squash(name):
            return cand
    return name


def overbridge_targets(model):
    """Elektron plugins loaded in Live reach their hardware over the Overbridge USB link,
    not over a CoreMIDI port."""
    seen, out = set(), []
    for p in model["plugins"]:
        if "elektron" in p["vendor"].lower() and p["name"] not in seen:
            seen.add(p["name"]); out.append(p["name"])
    return out


def resolve(msg_type, channel, source_port, model, chanmap=None, sent_by_us=None):
    """-> list of dicts {device, via, basis, why}. Never invents a device name."""
    chanmap = chanmap if chanmap is not None else load_chanmap()
    out = []
    if sent_by_us:
        out.append(dict(device=sent_by_us["port"], via="this tool -> CoreMIDI port",
                        basis="observed", why=f"we transmitted it on ch {sent_by_us['channel']}"))
        return out
    src = port_alias(source_port, model)
    fin = model["inputs"].get(src)
    running = live_running()

    if not running:
        out.append(dict(device="(nothing)", via="-", basis="configured",
                        why="Ableton Live is not running, so nothing on this Mac forwards this port"))
        return out
    if fin is None:
        out.append(dict(device="?", via="-", basis="unknown", why=f"Live's log has no entry for input '{source_port}'"))
        return out

    if msg_type in REALTIME:
        if fin.get("sync"):
            out.append(dict(device="Ableton Live transport", via=f"{src} (Sync enabled)", basis="configured",
                            why="this input has Sync=true, so Live slaves its transport to it"))
            for d, f in model["outputs"].items():
                if f.get("sync"):
                    out.append(dict(device=d, via="Live Sync out", basis="configured", why=f"output '{d}' has Sync=true"))
        else:
            out.append(dict(device="(dropped)", via=f"{src} (Sync disabled)", basis="blocked",
                            why="this input has Sync=false: Live ignores its clock and transport, and never passes "
                                "realtime messages into tracks"))
        return out

    # notes / CC / PC / bend / aftertouch
    if not fin.get("track") and not fin.get("remote"):
        out.append(dict(device="(dropped)", via=f"{src}", basis="blocked",
                        why="this input has Track=false and Remote=false, so Live accepts nothing from it"))
        return out
    if fin.get("remote") and not fin.get("track"):
        out.append(dict(device="Ableton Live (remote control)", via=f"{src} (Remote only)", basis="configured",
                        why="Remote=true, Track=false: messages map Live's own parameters, they do not reach a device"))
        return out

    mapped = chanmap.get(str(channel)) if channel is not None else None
    if mapped:
        via = mapped.get("via", "Live track -> " + mapped.get("device", "?"))
        basis = "assumed"
        out.append(dict(device=mapped.get("device", "?"), via=via, basis=basis,
                        why=f"routing.json maps channel {channel} to this destination (edit that file to correct it)"))
    obt = overbridge_targets(model)
    for name in obt:
        out.append(dict(device=name + " (hardware)", via="Live track -> " + name + " plugin -> Overbridge USB",
                        basis="configured", why=f"the {name} plug-in is loaded in Live; a track whose MIDI To is that "
                                                "plug-in reaches the hardware over Overbridge, bypassing CoreMIDI"))
    for d, f in model["outputs"].items():
        if f.get("track"):
            out.append(dict(device=d, via=f"Live track -> {d}", basis="configured",
                            why=f"output '{d}' has Track=true, so a track can address it"))
    blocked = [d for d, f in model["outputs"].items() if not any(f.values())]
    for d in blocked:
        out.append(dict(device=d, via="-", basis="blocked",
                        why=f"output '{d}' has Track, Sync and Remote all false: Live cannot send to its MIDI port"))
    if not out:
        out.append(dict(device="?", via=f"Live track from {src}", basis="unknown",
                        why="Live accepts this input but no enabled output or plug-in target was found in the log"))
    return out


def summary(model=None):
    model = model or parse_live_log()
    L = []
    L.append(f"Live log       : {model['log']}")
    L.append(f"device matrix  : {model['when'] or 'not found'}")
    L.append(f"Live running   : {'yes' if live_running() else 'no'}")
    L.append(f"document       : {model['document'] or '?'}")
    if model["inputs"]:
        L.append("inputs  (Track/Sync/Remote):")
        for n, f in model["inputs"].items():
            L.append(f"  {n:34} {str(f['track']):5} {str(f['sync']):5} {str(f['remote']):5}")
    if model["outputs"]:
        L.append("outputs (Track/Sync/Remote):")
        for n, f in model["outputs"].items():
            tag = "   <- all disabled" if not any(f.values()) else ""
            L.append(f"  {n:34} {str(f['track']):5} {str(f['sync']):5} {str(f['remote']):5}{tag}")
    ob = overbridge_targets(model)
    L.append("Elektron plug-ins loaded: " + (", ".join(ob) if ob else "none"))
    cm = load_chanmap()
    L.append(f"channel map    : {CFG.name} " + (f"({len(cm)} channels)" if cm else "(absent; destinations stay 'configured'/'unknown')"))
    return "\n".join(L)


def export(path=None):
    """Write a compact routing snapshot the Max for Live device can read (it cannot run Python)."""
    model = parse_live_log()
    doc = dict(generated=time.strftime("%Y-%m-%d %H:%M:%S"), live_running=live_running(),
               matrix_when=model["when"], document=model["document"],
               inputs=model["inputs"], outputs=model["outputs"],
               overbridge=overbridge_targets(model), chanmap=load_chanmap())
    p = pathlib.Path(path) if path else (pathlib.Path(__file__).resolve().parent / "routing.live.json")
    p.write_text(json.dumps(doc, indent=1))
    dest = pathlib.Path.home() / "Music/Music Production/Hardware/Octatrack/Software/Octatrack Bridge/snapshots/routing.live.json"
    if dest.parent.exists():
        dest.write_text(json.dumps(doc, indent=1))
    return p


if __name__ == "__main__":
    import sys
    if "--export" in sys.argv:
        i = sys.argv.index("--export")
        arg = sys.argv[i + 1] if len(sys.argv) > i + 1 and not sys.argv[i + 1].startswith("-") else None
        print("wrote", export(arg))
    else:
        print(summary())
