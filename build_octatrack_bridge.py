#!/usr/bin/env python3
"""build_octatrack_bridge.py — generates 'Octatrack Bridge.maxpat' / '.amxd' (Max MIDI Effect)
and installs it with otbridge.js into Live's User Library.

Four zones, the first three after the MKII's own layout (LAYOUT_v0.3.md):
  MIDI I/O     separate INPUT and OUTPUT sub-panels, connection status, and an ACTIVITY strip
               that contains NO interactive objects, so monitoring cannot change routing
  PERFORMANCE  track filter, scene A left of the crossfader and scene B right of it, send action
  DISPLAY      PREVIEW | MONITOR grid, pattern selectors, status lines
  SYNC         Live's tempo (two-way), transport to the OT, RESYNC on the next bar (otsync.js)
"""
import json, os, shutil, struct

HERE = os.path.dirname(os.path.abspath(__file__))
NAME = "Octatrack Bridge"
W, H = 1086, 168
FONT_BUMP = 2         # every label and control two points above its design size, for legibility in Live

PANEL    = [0.16, 0.17, 0.18, 1.0]
RECESS   = [0.11, 0.12, 0.13, 1.0]
BORDER   = [0.26, 0.27, 0.28, 1.0]
ORANGE   = [0.95, 0.42, 0.15, 1.0]
LABEL    = [0.88, 0.89, 0.90, 1.0]
DIM      = [0.55, 0.57, 0.58, 1.0]
LIVE_ON  = [0.35, 0.85, 0.45, 1.0]
WARN     = [0.90, 0.25, 0.20, 1.0]

boxes, lines = [], []
_n = [0]
PY_OFF = 700          # patching-rect y offset: keep the logic below the presentation area


def box(maxclass, x, y, w, h, text=None, pres=None, **kw):
    _n[0] += 1
    bid = f"obj-{_n[0]}"
    b = {"id": bid, "maxclass": maxclass, "patching_rect": [x, y, w, h]}
    if text is not None:
        b["text"] = text
    if pres:
        b["presentation"] = 1
        b["presentation_rect"] = list(pres)
    b.update(kw)
    boxes.append({"box": b})
    return bid


def line(src, dst, so=0, di=0):
    lines.append({"patchline": {"source": [src, so], "destination": [dst, di], "hidden": 0, "midpoints": []}})


def panel(x, y, w, h, color, border=BORDER):
    return box("panel", x, y + PY_OFF, w, h, pres=[x, y, w, h], mode=0,
               bgcolor=color, bgfillcolor_type="color", bgfillcolor_color=color,
               bordercolor=border, border=1, rounded=2)


def comment(text, x, y, w, h, size=7, color=LABEL, **kw):
    size += FONT_BUMP
    h = max(h, size + 4)
    return box("comment", x, y + PY_OFF, w, h, text, pres=[x, y, w, h],
               fontsize=size, fontname="Arial", textcolor=color, numinlets=1, numoutlets=0, **kw)


def header(text, x, y, w):
    return comment(text, x, y, w, 12, 8, ORANGE)


def newobj(text, x, y, w, nin, nout, outlettype, **kw):
    return box("newobj", x, y, w, 22, text, numinlets=nin, numoutlets=nout, outlettype=outlettype, **kw)


def msg(text, x, y, w):
    return box("message", x, y, w, 22, text, numinlets=2, numoutlets=1, outlettype=[""])


def param(short, long, ptype, enum=None, initial=None, extra=None, invisible=0):
    v = {"parameter_shortname": short, "parameter_longname": long,
         "parameter_type": ptype, "parameter_invisible": invisible}
    if enum is not None:
        v["parameter_enum"] = enum
    if initial is not None:
        v["parameter_initial_enable"] = 1
        v["parameter_initial"] = initial
    if extra:
        v.update(extra)
    return {"valueof": v}


def button(label, x, y, w, h, name):
    return box("live.text", x, y + PY_OFF, w, h, pres=[x, y, w, h], mode=0, text=label, texton=label,
               fontsize=8 + FONT_BUMP, numinlets=1, numoutlets=2, outlettype=["", ""], parameter_enable=1,
               activebgoncolor=ORANGE, varname=name,
               saved_attribute_attributes=param(name, name, 2, ["0", "1"], invisible=1))


def toggle(label, x, y, w, h, name, initial=1):
    return box("live.text", x, y + PY_OFF, w, h, pres=[x, y, w, h], mode=1, text=label, texton=label,
               fontsize=8 + FONT_BUMP, numinlets=1, numoutlets=2, outlettype=["", ""], parameter_enable=1,
               activebgoncolor=ORANGE, varname=name,
               saved_attribute_attributes=param(name, name, 2, ["off", "on"], [initial], invisible=1))


def livemenu(items, x, y, w, h, name, initial=None, invisible=1):
    return box("live.menu", x, y + PY_OFF, w, h, pres=[x, y, w, h], fontsize=8 + FONT_BUMP,
               numinlets=1, numoutlets=3, outlettype=["", "", "float"], parameter_enable=1,
               items=[], varname=name,
               saved_attribute_attributes=param(name, name, 2, items, initial, invisible=invisible))


def livetab(items, x, y, w, h, name):
    return box("live.tab", x, y + PY_OFF, w, h, pres=[x, y, w, h], fontsize=8 + FONT_BUMP,
               numinlets=1, numoutlets=3, outlettype=["", "", "float"], parameter_enable=1,
               num_lines_patching=1, num_lines_presentation=1, mode=0, spacing_x=1, spacing_y=1,
               activebgoncolor=ORANGE, varname=name,
               saved_attribute_attributes=param(name, name, 2, items, [0], invisible=1))


def umenu(x, y, w, h, name):
    """Port selectors are NOT Live parameters: they must hold dynamic port names."""
    return box("umenu", x, y + PY_OFF, w, h, pres=[x, y, w, h], fontsize=8 + FONT_BUMP, arrow=1,
               numinlets=1, numoutlets=3, outlettype=["int", "", ""],
               items=["(reading the track's routing…)"], varname=name,
               bgcolor=RECESS, textcolor=LABEL, bordercolor=BORDER)


def press(bid, x, y):
    r = newobj("route 1 bang", x, y, 80, 1, 3, ["", "", ""])
    line(bid, r)
    t = newobj("t b", x, y + 28, 30, 1, 1, ["bang"])
    line(r, t, 0, 0)
    line(r, t, 1, 0)
    return t


# ============================== ZONE 1 — MIDI I/O ==============================
panel(6, 2, 294, 164, PANEL)
header("MIDI I/O", 12, 5, 70)

panel(12, 20, 282, 42, RECESS)
comment("INPUT", 18, 23, 44, 11, 7, DIM)
in_menu = umenu(62, 22, 170, 15, "InPort")
in_stat = comment("—", 236, 23, 54, 11, 7, DIM)
in_name = comment("reading…", 18, 40, 214, 11, 7, LABEL)
in_dot = comment("●", 236, 40, 14, 11, 9, [0.22, 0.23, 0.24, 1.0])

panel(12, 66, 282, 42, RECESS)
comment("OUTPUT", 18, 69, 44, 11, 7, DIM)
out_menu = umenu(62, 68, 170, 15, "OutPort")
comment("CH", 236, 69, 16, 11, 7, DIM)
chbox = box("live.numbox", 254, 68 + PY_OFF, 36, 15, pres=[254, 68, 36, 15], fontsize=8 + FONT_BUMP,
            numinlets=1, numoutlets=2, outlettype=["", "float"], parameter_enable=1, varname="MIDIChannel",
            saved_attribute_attributes=param("Ch", "MIDI Channel", 1, None, [10],
                                             {"parameter_mmin": 1, "parameter_mmax": 16, "parameter_unitstyle": 0},
                                             invisible=1))
out_stat = comment("NOT ARMED", 18, 86, 150, 11, 7, DIM)
out_dot = comment("●", 236, 86, 14, 11, 9, [0.22, 0.23, 0.24, 1.0])

# ACTIVITY: display only. No interactive object is placed inside this panel.
panel(12, 112, 282, 50, RECESS)
header("ACTIVITY", 18, 114, 60)
comment("IN", 96, 115, 14, 10, 7, DIM)
act_in = comment("●", 112, 114, 12, 11, 9, [0.22, 0.23, 0.24, 1.0])
comment("OUT", 132, 115, 22, 10, 7, DIM)
act_out = comment("●", 156, 114, 12, 11, 9, [0.22, 0.23, 0.24, 1.0])
latest = comment("waiting for MIDI", 18, 130, 276, 12, 8, LABEL)
destln = comment("Unknown destination", 18, 146, 276, 11, 7, DIM)

# ============================== ZONE 2 — PERFORMANCE ===========================
panel(306, 2, 254, 164, PANEL)
header("PERFORMANCE", 312, 5, 90)
comment("TRACK", 312, 21, 40, 11, 7, DIM)
tfil = livetab(["ALL", "T1", "T2", "T3", "T4", "T5", "T6", "T7", "T8"], 312, 34, 242, 16, "TrackFilter")

comment("A", 312, 58, 10, 12, 8, LABEL)
scA = livemenu([str(i) for i in range(1, 17)], 324, 57, 64, 16, "SceneA", [0])
comment("B", 478, 58, 10, 12, 8, LABEL)
scB = livemenu([str(i) for i in range(1, 17)], 490, 57, 64, 16, "SceneB", [0])

xfader = box("live.slider", 312, 80 + PY_OFF, 242, 20, pres=[312, 80, 242, 20], parameter_enable=1,
             showname=0, shownumber=1, orientation=1, numinlets=1, numoutlets=2,
             outlettype=["", "float"], varname="Crossfader",
             saved_attribute_attributes=param("XFade", "Crossfader", 1, None, None,
                                              {"parameter_mmin": 0, "parameter_mmax": 127, "parameter_unitstyle": 0}))
comment("XFADE   A  ◄————————————►  B", 312, 102, 242, 11, 7, DIM)

b_send = button("SEND VALUES TO OCTATRACK", 312, 116, 242, 18, "Send")
snapln = comment("no snapshot loaded", 312, 138, 242, 22, 7, DIM)

# ============================== ZONE 3 — DISPLAY ===============================
panel(566, 2, 428, 164, PANEL)
view = livetab(["PREVIEW", "MONITOR"], 572, 5, 110, 15, "View")
comment("Bank", 690, 7, 26, 11, 7, DIM)
bankm = livemenu(list("ABCDEFGHIJKLMNOP"), 718, 5, 40, 15, "Bank", [0])
comment("Ptn", 764, 7, 20, 11, 7, DIM)
patm = livemenu([str(i) for i in range(1, 17)], 786, 5, 40, 15, "Pattern", [0])
t_follow = toggle("Follow PC", 832, 5, 62, 15, "FollowPC", 1)
b_load = button("IMPORT…", 900, 5, 88, 15, "LoadProject")

cell = box("jit.cellblock", 572, 24 + PY_OFF, 416, 108, pres=[572, 24, 416, 108],
           numinlets=2, numoutlets=4, outlettype=["list", "", "", ""], fontsize=8 + FONT_BUMP,
           cols=7, rows=20, colwidth=58, rowheight=12 + FONT_BUMP, celllines=0, scrollbars=1,
           bgcolor=RECESS, bgcell=RECESS, textcolor=LABEL, bgcell2=[0.13, 0.14, 0.15, 1.0])
hwln = comment("HW   (nothing received)", 572, 136, 416, 12, 7, DIM)
lcln = comment("LOCAL —", 572, 150, 416, 12, 7, DIM)

# ============================== ZONE 4 — SYNC ==================================
panel(1000, 2, 80, 164, PANEL)
header("SYNC", 1006, 5, 60)
# a plain flonum, not a Live parameter: Live's tempo is the only stored value
bpm_box = box("flonum", 1006, 22 + PY_OFF, 68, 22, pres=[1006, 22, 68, 22], fontsize=13 + FONT_BUMP,
              fontname="Arial Bold", numinlets=1, numoutlets=2, outlettype=["", "bang"], varname="LiveBPM",
              minimum=20.0, maximum=999.0, numdecimalplaces=1, bgcolor=RECESS, textcolor=LABEL, tricolor=ORANGE)
comment("BPM (Live)", 1006, 46, 68, 11, 7, DIM)
t_link = toggle("SYNC BPM", 1006, 64, 68, 18, "SyncBPM", 1)
t_run = toggle("SYNC RUN", 1006, 86, 68, 18, "SyncRun", 0)
b_realign = button("RESYNC", 1006, 108, 68, 18, "Resync")
syncln = comment("", 1006, 130, 68, 34, 6, DIM)

# ============================== logic ==========================================
js = newobj("js otbridge.js", 400, 300, 140, 2, 4, ["", "", "", ""])
mi = newobj("midiin", 600, 220, 50, 1, 1, ["int"])
line(mi, js, 0, 1)
mo = newobj("midiout", 400, 420, 50, 1, 0, [])
line(js, mo, 0, 0)

# UI -> js
for src, sel, x in ((xfader, "xf", 20), (scA, "sceneA", 120), (scB, "sceneB", 220), (chbox, "chan", 320),
                    (bankm, "bank", 420), (patm, "pattern", 520), (t_follow, "followpc", 620),
                    (tfil, "trackfilter", 720), (view, "setview", 820),
                    (in_menu, "inport", 920), (out_menu, "outport", 1020)):
    p = newobj(f"prepend {sel}", x, 250, 110, 1, 1, [""])
    line(src, p, 0, 0)
    line(p, js)

t_send = press(b_send, 1120, 200)
m_send = msg("send", 1120, 262, 50)
line(t_send, m_send)
line(m_send, js)

t_load = press(b_load, 1200, 200)
od = newobj("opendialog", 1200, 262, 80, 1, 2, ["", "bang"])
line(t_load, od)
pl = newobj("prepend load", 1200, 292, 100, 1, 1, [""])
line(od, pl)
line(pl, js)

ltd = newobj("live.thisdevice", 1300, 200, 100, 1, 3, ["bang", "int", "int"])
tb = newobj("t b", 1300, 232, 30, 1, 1, ["bang"])
line(ltd, tb)
m_init = msg("init", 1300, 262, 50)
line(tb, m_init)
line(m_init, js)

# SYNC zone: its own script, the same midiout; RESYNC asks otbridge.js to resend crossfader + scenes
sync = newobj("js otsync.js", 1500, 300, 120, 1, 4, ["", "", "", ""])
line(m_init, sync)
line(sync, mo, 0, 0)
line(sync, bpm_box, 1, 0)
line(sync, js, 2, 0)
line(sync, syncln, 3, 0)
for src, sel, x in ((bpm_box, "bpm", 1500), (t_link, "link", 1610), (t_run, "run", 1720)):
    p = newobj(f"prepend {sel}", x, 250, 100, 1, 1, [""])
    line(src, p, 0, 0)
    line(p, sync)
t_realign = press(b_realign, 1830, 200)
m_realign = msg("realign", 1830, 262, 60)
line(t_realign, m_realign)
line(m_realign, sync)

# js outlet 1 -> UI
rt = newobj("route xf sceneA sceneB bank pattern inclear initem outclear outitem inname outname "
            "instatus outstatus indot ionote latest dest snaplabel dotin dotout", 400, 470, 900, 1, 21, [""] * 21)
line(js, rt, 1, 0)

for i, dst in enumerate((xfader, scA, scB, bankm, patm)):
    ps = newobj("prepend set", 60 + 110 * i, 510, 90, 1, 1, [""])
    line(rt, ps, i, 0)
    line(ps, dst)

m_inclear = msg("clear", 620, 510, 50); line(rt, m_inclear, 5, 0); line(m_inclear, in_menu)
p_initem = newobj("prepend append", 680, 510, 110, 1, 1, [""]); line(rt, p_initem, 6, 0); line(p_initem, in_menu)
m_outclear = msg("clear", 800, 510, 50); line(rt, m_outclear, 7, 0); line(m_outclear, out_menu)
p_outitem = newobj("prepend append", 860, 510, 110, 1, 1, [""]); line(rt, p_outitem, 8, 0); line(p_outitem, out_menu)

for i, dst in ((9, in_name), (11, in_stat), (12, out_stat), (15, latest), (16, destln), (17, snapln)):
    ps = newobj("prepend set", 60 + 90 * (i % 8), 550 + 26 * (i // 8), 80, 1, 1, [""])
    line(rt, ps, i, 0)
    line(ps, dst)
out_name_ps = newobj("prepend set", 700, 550, 80, 1, 1, [""]); line(rt, out_name_ps, 10, 0)

# connection dot + activity dots: colour messages, never parameters
def dot_pair(outlet_idx, target, x, on_color):
    s = newobj("sel 1 0", x, 600, 70, 1, 3, ["bang", "bang", ""])
    line(rt, s, outlet_idx, 0)
    on = msg(f"textcolor {on_color[0]} {on_color[1]} {on_color[2]} 1.", x, 630, 150)
    off = msg("textcolor 0.22 0.23 0.24 1.", x, 658, 150)
    line(s, on, 0, 0)
    line(s, off, 1, 0)
    line(on, target)
    line(off, target)

dot_pair(13, in_dot, 60, LIVE_ON)
dot_pair(18, act_in, 240, LIVE_ON)
dot_pair(19, act_out, 420, ORANGE)

# js outlet 2 -> grid, outlet 3 -> status lines
line(js, cell, 2, 0)
rs = newobj("route set set2 set3", 400, 620, 160, 1, 4, [""] * 4)
line(js, rs, 3, 0)
for i, dst in enumerate((hwln, lcln, snapln)):
    ps = newobj("prepend set", 600 + 110 * i, 650, 90, 1, 1, [""])
    line(rs, ps, i, 0)
    line(ps, dst)

DESC = (f"{NAME} — Octatrack MKII companion. Crossfader (CC 48) and scene A/B select (CC 55/56) with hardware "
        "feedback, a live MIDI monitor with a destination column read from this Mac's routing, and a calculated "
        "preview of the page-1 parameters the crossfader morphs, taken from a project snapshot imported "
        "beforehand. Runs in normal playing mode and never touches the CF card. Nothing is transmitted on load "
        "or preset restore.")
patcher = {"patcher": {
    "fileversion": 1,
    "appversion": {"major": 9, "minor": 1, "revision": 5, "architecture": "x64", "modernui": 1},
    "classnamespace": "box", "rect": [100.0, 100.0, 1400.0, 900.0],
    "openrect": [0.0, 0.0, float(W), float(H)], "bglocked": 0, "openinpresentation": 1,
    "default_fontsize": 10.0, "default_fontface": 0, "default_fontname": "Arial",
    "gridonopen": 1, "gridsize": [15.0, 15.0], "gridsnaponopen": 1, "objectsnaponopen": 1,
    "statusbarvisible": 2, "toolbarvisible": 1, "lefttoolbarpinned": 0, "toptoolbarpinned": 0,
    "righttoolbarpinned": 0, "bottomtoolbarpinned": 0, "toolbars_unpinned_last_save": 0,
    "tallnewobj": 0, "boxanimatetime": 200, "enablehscroll": 1, "enablevscroll": 1,
    "devicewidth": float(W), "description": DESC,
    "digest": "Octatrack crossfader, scenes and MIDI monitor",
    "tags": "Octatrack Elektron crossfader scenes MIDI monitor", "style": "",
    "subpatcher_template": "", "boxes": boxes, "lines": lines, "dependency_cache": [], "autosave": 0}}

# Max draws the FIRST box in the list on top, so background panels must come last
# (stock Ableton devices do the same) or they hide every control in Live.
boxes.sort(key=lambda b: b["box"]["maxclass"] == "panel")
maxpat = json.dumps(patcher, indent=1)
open(os.path.join(HERE, f"{NAME}.maxpat"), "w").write(maxpat)
body = maxpat.encode()
amxd = (b"ampf" + struct.pack("<I", 4) + b"mmmm" + b"meta" + struct.pack("<I", 4)
        + struct.pack("<I", 0) + b"ptch" + struct.pack("<I", len(body)) + body)
open(os.path.join(HERE, f"{NAME}.amxd"), "wb").write(amxd)

dest = os.path.expanduser(f"~/Music/Music Production/Samples/User Library/Presets/MIDI Effects/Max MIDI Effect/{NAME}")
os.makedirs(dest, exist_ok=True)
for f in (f"{NAME}.amxd", "otbridge.js", "otsync.js"):
    shutil.copy2(os.path.join(HERE, f), os.path.join(dest, f))
for stale in ("OT Bridge.amxd", "otbridge.js"):
    old = os.path.expanduser(f"~/Music/Music Production/Samples/User Library/Presets/MIDI Effects/Max MIDI Effect/OT Bridge")
    if os.path.isdir(old):
        shutil.rmtree(old)
        break
print(f"wrote {NAME}.maxpat ({len(boxes)} boxes, {len(lines)} lines) and {NAME}.amxd ({len(amxd)} bytes)")
print(f"installed -> {dest}")
