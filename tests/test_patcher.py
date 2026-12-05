"""test_patcher.py — structure checks on the generated devices (device/*.amxd), without Max.
Usage: python3 tests/test_patcher.py   (exit 1 on any failure)
"""
import json
import os
import re
import subprocess
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
DEVICE = os.path.join(ROOT, "device")
failures = []


def check(ok, what):
    print(("ok   " if ok else "FAIL ") + what)
    if not ok:
        failures.append(what)


def load(name, jsui_face=True):
    raw = open(os.path.join(DEVICE, f"{name}.amxd"), "rb").read()
    check(raw[:4] == b"ampf" and raw[8:12] == b"mmmm", f"{name}: amxd container is a MIDI effect")
    size = int.from_bytes(raw[28:32], "little")
    check(raw[24:28] == b"ptch" and size == len(raw) - 32, f"{name}: ptch chunk length matches")
    p = json.loads(raw[32:])["patcher"]
    boxes = {b["box"]["id"]: b["box"] for b in p["boxes"]}
    lines = [(l["patchline"]["source"], l["patchline"]["destination"]) for l in p["lines"]]
    bad = [(s, d) for s, d in lines if s[0] not in boxes or d[0] not in boxes
           or s[1] >= boxes[s[0]]["numoutlets"] or d[1] >= boxes[d[0]]["numinlets"]]
    check(not bad, f"{name}: {len(lines)} lines use existing boxes, outlets and inlets")
    shown = [b for b in boxes.values() if b.get("presentation")]
    if jsui_face:
        check(len(shown) == 1 and shown[0]["maxclass"] == "jsui", f"{name}: the jsui panel is the only thing shown")
    for b in boxes.values():
        f = b.get("filename") or (b.get("text", "").split()[1] if b.get("text", "").startswith("js ") else None)
        if f:
            check(os.path.exists(os.path.join(DEVICE, f)), f"{name}: {f} exists next to the device")
    names = [b["saved_attribute_attributes"]["valueof"]["parameter_longname"]
             for b in boxes.values() if "saved_attribute_attributes" in b]
    check(len(names) == len(set(names)), f"{name}: {len(names)} parameter long names are unique")
    return boxes, lines


def by_text(boxes, prefix):
    return [i for i, b in boxes.items() if b.get("text", "").startswith(prefix)]


def model(expr):
    return json.loads(subprocess.check_output(["node", "-e", f"const m=require('./device/js/model.js');"
                                               f"console.log(JSON.stringify({expr}))"], cwd=ROOT))


count, xf_index = model("m.PARAM_COUNT"), model("[m.IDX_XFADE,m.IDX_SCENE_A,m.IDX_SCENE_B]")

# ------------------------------------------------------------------ Octatrack Bridge
boxes, lines = load("Octatrack Bridge")
core = by_text(boxes, "js otcore.js")[0]
params = {b["varname"]: i for i, b in boxes.items() if re.fullmatch(r"p\d+", b.get("varname", ""))}
check(sorted(int(v[1:]) for v in params) == list(range(count)), f"{count} controllable CCs are parameters p0..p{count - 1}")
automatable = [b for b in boxes.values() if "saved_attribute_attributes" in b
               and b["saved_attribute_attributes"]["valueof"]["parameter_invisible"] == 0]
check(len(automatable) == count, "exactly those are automatable; panel state is stored only")
wired = 0
for var, bid in params.items():
    pre = [d[0] for s, d in lines if s[0] == bid]
    wired += any(boxes[x].get("text") == f"prepend p {var[1:]}" and (x, core) in [(s[0], d[0]) for s, d in lines]
                 for x in pre)
check(wired == count, "each parameter reaches the core as 'p <its index>'")

panel_out = set(re.findall(r'send\("(\w+)"', open(os.path.join(DEVICE, "js", "panel.js")).read()))
route = next(b for b in boxes.values() if b.get("text", "").startswith("route ui act"))
check(panel_out <= set(route["text"].split()[1:]), f"every panel message is routed: {sorted(panel_out)}")
check(by_text(boxes, "send otb.link.out") and by_text(boxes, "receive otb.link.in"), "link: sends out, receives in")
check(any(boxes[s[0]].get("text") == "midiin" and boxes[d[0]].get("text") == "midiout" for s, d in lines),
      "clips on the track still reach the unit (midiin -> midiout)")
edges = {(s[0], d[0]) for s, d in lines}
info, names, to_core = by_text(boxes, "midiinfo")[0], by_text(boxes, "route append")[0], by_text(boxes, "prepend port")[0]
check({(info, names), (names, to_core), (to_core, core)} <= edges, "midiinfo names reach the core as 'port <name>'")
scan_msgs = [i for i, b in boxes.items() if b["maxclass"] == "message" and b.get("text") in ("portscan", "portsdone")]
check(len(scan_msgs) == 2 and all((i, core) in edges for i in scan_msgs), "each scan is framed by portscan / portsdone")
check(by_text(boxes, "qmetro"), "the port scan repeats on a low-priority qmetro")

banks = by_text(boxes, "live.banks")
check(len(banks) == 1 and any(s == [core, 3] and d[0] == banks[0] for s, d in lines),
      "Push banks: the core's outlet 3 drives one live.banks")
answer = by_text(boxes, "prepend bankcount")
check(answer and (by_text(boxes, "route count")[0], answer[0]) in edges and (answer[0], core) in edges,
      "live.banks' count comes back to the core as 'bankcount'")
long_names = set(model("Array.from({length:m.PARAM_COUNT},(_, i)=>m.paramLongName(i))"))
check(long_names <= {b["saved_attribute_attributes"]["valueof"]["parameter_longname"]
                     for b in boxes.values() if "saved_attribute_attributes" in b},
      "every parameter's Live name is the one live.banks is given (model.paramLongName)")

device = by_text(boxes, "live.thisdevice")[0]
widths = [i for i, b in boxes.items() if b.get("text", "").startswith("setwidth ")]
check(sorted(boxes[i]["text"] for i in widths) == ["setwidth 1500", "setwidth 900"]
      and all((i, device) in edges for i in widths), "COMPACT / WIDE: setwidth 900 / 1500 into live.thisdevice")
compact = next(i for i, b in boxes.items() if b.get("varname") == "Compact")
check(any(s[0] == compact and boxes[d[0]].get("text") == "i" for s, d in lines),
      "the stored Compact value drives the width (re-sent whenever Live recalls it)")
check(by_text(boxes, "prepend resync"), "otsync's RESYNC pending reaches the panel")

sub = next(i for i, b in boxes.items() if b.get("text") == "p OTPerf")
inner = {b["box"]["id"]: b["box"] for b in boxes[sub]["patcher"]["boxes"]}
inner_edges = {(l["patchline"]["source"][0], l["patchline"]["destination"][0]) for l in boxes[sub]["patcher"]["lines"]}
face = [b for b in inner.values() if b["maxclass"] == "jsui"]
check(len(face) == 1 and os.path.exists(os.path.join(DEVICE, face[0]["filename"])), "PERF window: one jsui, otperf.js")
flags = next(i for i, b in inner.items() if "window flags float" in b.get("text", ""))
check((next(i for i, b in inner.items() if b.get("text") == "loadbang"), flags) in inner_edges
      and (flags, next(i for i, b in inner.items() if b.get("text") == "thispatcher")) in inner_edges,
      "PERF window floats: loadbang -> window flags float ... exec -> thispatcher, before it is opened")
check(any(s[0] == by_text(boxes, "pcontrol")[0] and d == [sub, 1] for s, d in lines), "pcontrol opens the window")
perfwin = next(i for i, b in boxes.items() if b.get("varname") == "PerfWindow")
check(any(s[0] == perfwin and boxes[d[0]].get("text") == "i" for s, d in lines),
      "the stored PerfWindow value reopens the window on load")
panel_box = next(i for i, b in boxes.items() if b["maxclass"] == "jsui")
fed_panel = {s[0] for s, d in lines if d == [panel_box, 0]}
fed_perf = {s[0] for s, d in lines if d == [sub, 0]}
check(fed_panel and fed_panel == fed_perf, f"the PERF window hears all {len(fed_panel)} sources the panel hears")
check((sub, next(i for i, b in boxes.items() if b.get("text", "").startswith("route ui act"))) in edges,
      "its clicks are routed like the panel's")

# ------------------------------------------------------------------ OT Crossfader
boxes, lines = load("OT Crossfader")
check(by_text(boxes, "send otb.link.in") and by_text(boxes, "receive otb.link.out"), "crossfader link: the mirror image")
check(by_text(boxes, "route " + " ".join(map(str, xf_index))), f"crossfader uses model indices {xf_index}")
check(not by_text(boxes, "midiout"), "the crossfader device sends no MIDI itself")
unit_in = by_text(boxes, "prepend unit")
check(by_text(boxes, "route link unit") and unit_in and any(s[0] == unit_in[0] and boxes[d[0]]["maxclass"] == "jsui"
      for s, d in lines), "the Bridge's 'unit' report reaches the crossfader panel")

# ------------------------------------------------------------------ OT Instrument
boxes, lines = load("OT Instrument", jsui_face=False)
edges = {(s[0], d[0]) for s, d in lines}
js = by_text(boxes, "js otinstrument.js")[0]
midiin, midiout = [next(i for i, b in boxes.items() if b.get("text") == t) for t in ("midiin", "midiout")]
check(([midiin, 0], [js, 1]) in [(s, d) for s, d in lines] and (js, midiout) in edges
      and (midiin, midiout) not in edges, "instrument: every MIDI byte goes through the channel move, none around it")
check((by_text(boxes, "receive otinst.claims")[0], js) in edges and ([js, 2], [by_text(boxes, "send otinst.claims")[0], 0])
      in [(s, d) for s, d in lines], "instrument: claims go out and come back on otinst.claims")
spec = json.load(open(os.path.join(ROOT, "shared", "ot_audio_routing.json")))
tabs = {b["varname"]: b["saved_attribute_attributes"]["valueof"]["parameter_enum"] for b in boxes.values()
        if b["maxclass"] == "live.tab"}
check(tabs == {"Source": [x["label"] for x in spec["sources"]], "Mode": [m["label"] for m in spec["modes"]]},
      "instrument: SOURCE and OUTPUT offer exactly the shared map's choices")
stored = [b["saved_attribute_attributes"]["valueof"] for b in boxes.values() if "saved_attribute_attributes" in b]
check(all(v["parameter_invisible"] == 1 for v in stored), "instrument: routing settings are stored, never automated")
check(by_text(boxes, "midiinfo") and by_text(boxes, "qmetro"), "instrument: the port scan feeds the connection lamp")

print(f"\npatcher checks: {'all passed' if not failures else str(len(failures)) + ' FAILED'}")
sys.exit(1 if failures else 0)
