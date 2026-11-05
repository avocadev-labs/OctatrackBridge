"""build_instrument.py — generates OT Instrument (Max MIDI Effect): one Octatrack output played as a Live instrument.

Put it in front of Live's External Instrument (MIDI To = Elektron Octatrack DPS-1, Audio From = the OT's channels),
which owns MIDI out, the audio return and latency compensation. This device adds the shared 20-channel map
(SOURCE + STEREO / MONO L / MONO R only, so no invalid pair can be chosen), the MIDI CH move, the set-wide clash
check (otinst.claims) and the connection lamp. The 20-channel data is shared/ot_audio_routing.json, written into
the script so Max needs no file access.
"""
import json
import os

from build_bridge import port_scan
from maxpat import HERE, Patch, join_scripts, param

NAME = "OT Instrument"
W, H = 300, 169
SCRIPT = "otinstrument.js"
CLAIMS = "otinst.claims"
OUTLETS = {"live.tab": 3, "live.numbox": 2}
SPEC = os.path.join(HERE, "..", "shared", "ot_audio_routing.json")
BG, TEXT, GREEN, ORANGE = [0.11, 0.11, 0.12, 1.0], [0.85, 0.85, 0.85, 1.0], [0.27, 0.85, 0.42, 1.0], [1.0, 0.55, 0.1, 1.0]


def write_script():
    spec = json.load(open(SPEC))
    prelude = os.path.join(HERE, "js", "_spec.js")
    with open(prelude, "w") as f:
        f.write("var OT_AUDIO_SPEC = " + json.dumps(spec) + ";\n")
    join_scripts(os.path.join(HERE, SCRIPT), "_spec.js", "audiorouting.js", "connection.js", "instrument.js")
    os.remove(prelude)
    return spec


def label(p, text, x, y, w, color=TEXT):
    return p.box("comment", 600 + x, 600 + y, w, 18, text, pres=[x, y, w, 18], numinlets=1, numoutlets=0,
                 textcolor=color, fontsize=9.5, fontname="Arial Bold")


def control(p, maxclass, js, msg, varname, attrs, pres, **extra):
    """A stored Live control whose value reaches the script as '<msg> <value>'."""
    nout = OUTLETS[maxclass]
    x = 20 + 120 * sum(1 for b in p.boxes if b["box"].get("parameter_enable"))
    ui = p.box(maxclass, x, 300, pres[2], pres[3], pres=pres, numinlets=1, numoutlets=nout, outlettype=[""] * nout,
               parameter_enable=1, varname=varname, saved_attribute_attributes=attrs, **extra)
    to_js = p.obj(f"prepend {msg}", x, 340, 1, 1)
    p.line(ui, to_js)
    p.line(to_js, js)
    return ui


def build():
    spec = write_script()
    p = Patch(W, H)
    p.box("panel", 600, 560, W, H, pres=[0, 0, W, H], numinlets=1, numoutlets=0, bgcolor=BG, mode=0, background=1)
    label(p, "OT INSTRUMENT", 8, 6, 140, ORANGE)
    js = p.obj(f"js {SCRIPT}", 20, 400, 2, 3, w=130)

    sources = [s["label"] for s in spec["sources"]]
    modes = [m["label"] for m in spec["modes"]]
    tab = {"activebgoncolor": ORANGE, "bgoncolor": ORANGE, "textoncolor": [0, 0, 0, 1], "bgcolor": [0.2, 0.2, 0.21, 1],
           "textcolor": TEXT}
    label(p, "SOURCE", 8, 28, 60)
    control(p, "live.tab", js, "source", "Source", param("Source", "OT Source", 2, enum=sources, initial=0, invisible=1),
            [8, 44, 284, 30], num_lines_patching=2, num_lines_presentation=2, **tab)
    label(p, "OUTPUT", 8, 78, 60)
    control(p, "live.tab", js, "mode", "Mode", param("Mode", "OT Mode", 2, enum=modes, initial=0, invisible=1),
            [8, 94, 180, 17], **tab)
    label(p, "MIDI CH", 196, 78, 50)
    control(p, "live.numbox", js, "channel", "MidiCh", param("MIDI Ch", "OT MIDI Ch", 1, initial=1, lo=1, hi=16, invisible=1),
            [196, 94, 40, 17], activeslidercolor=ORANGE)
    label(p, "IN +", 244, 78, 40)
    control(p, "live.numbox", js, "offset", "InOffset", param("In Offset", "OT Input Offset", 1, initial=0, lo=0, hi=64,
            invisible=1), [244, 94, 48, 17], activeslidercolor=ORANGE)
    status = p.box("comment", 600, 760, 284, 30, "", pres=[8, 118, 284, 30], numinlets=1, numoutlets=0,
                   textcolor=GREEN, fontsize=10.0, fontname="Arial Bold", linecount=2)
    p.line(js, status, 1)
    label(p, "External Instrument after this: MIDI To = Octatrack DPS-1", 8, 150, 284, [0.55, 0.55, 0.57, 1.0])

    thisdevice = p.obj("live.thisdevice", 20, 200, 1, 3, ["bang", "int", "int"], w=100)
    start = p.obj("t b b b", 20, 230, 1, 3, ["bang"] * 3)
    p.line(thisdevice, start)
    init = p.message("init", 20, 260)
    p.line(start, init, 2)
    p.line(init, js)
    port_scan(p, start, js)

    midiin = p.obj("midiin", 300, 360, 1, 1, ["int"])
    midiout = p.obj("midiout", 300, 470, 1, 0, [])
    p.line(midiin, js, 0, 1)
    p.line(js, midiout, 0)
    send = p.obj(f"send {CLAIMS}", 160, 470, 1, 0, [])
    p.line(js, send, 2)
    receive = p.obj(f"receive {CLAIMS}", 160, 360, 0, 1)
    p.line(receive, js)

    desc = ("OT Instrument — one Octatrack output (T1-T8, MAIN, CUE; stereo, mono L or mono R) as a Live instrument. "
            "Place it before an External Instrument (MIDI To: Elektron Octatrack DPS-1): it moves notes/CCs to MIDI CH, "
            "shows which Live input to use, sets it when Live allows, and reports a CLASH when another OT Instrument "
            "in the set already plays the same channels.")
    return p.save(HERE, NAME, desc)


if __name__ == "__main__":
    print("wrote", build())
