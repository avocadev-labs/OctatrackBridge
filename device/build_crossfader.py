"""build_crossfader.py — generates the OT Crossfader device (Max MIDI Effect): just the Octatrack's crossfader and
scene A/B, big, on any track. It sends nothing itself: its three parameters go to the Octatrack Bridge through
[send otb.link.in]; the Bridge sends CC 48/55/56 and its own changes come back through otb.link.out.
"""
import os

from build_bridge import LINK_IN, LINK_OUT
from maxpat import HERE, Patch, join_scripts, param

NAME = "OT Crossfader"
W, H = 540, 169
PANEL_JS = "otxfpanel.js"
XFADE, SCENE_A, SCENE_B = 296, 297, 298       # model.js IDX_XFADE / IDX_SCENE_A / IDX_SCENE_B (checked by the tests)


def build():
    p = Patch(W, H)
    panel = p.box("jsui", 20, 700, W, H, pres=[0, 0, W, H], filename=PANEL_JS, parameter_enable=0, border=0,
                  numinlets=1, numoutlets=1, outlettype=[""], varname="panel")
    route = p.obj("route xf sceneA sceneB", 20, 900, 1, 4, w=160)
    p.line(panel, route)
    send = p.obj(f"send {LINK_IN}", 20, 1200, 1, 0, [])
    receive = p.obj(f"receive {LINK_OUT}", 400, 900, 0, 1)
    from_bridge = p.obj("route link unit", 400, 930, 1, 3)
    p.line(receive, from_bridge)
    by_index = p.obj(f"route {XFADE} {SCENE_A} {SCENE_B}", 400, 960, 1, 4, w=140)
    p.line(from_bridge, by_index)
    answered = p.message("link", 560, 960)
    p.line(from_bridge, answered)
    p.line(answered, panel)
    unit = p.obj("prepend unit", 640, 960, 1, 1)       # the Bridge's port scan: is the Octatrack connected
    p.line(from_bridge, unit, 1)
    p.line(unit, panel)

    params = [(XFADE, "XFade", "OT Crossfader", None), (SCENE_A, "Scene A", "OT Scene A", [str(n) for n in range(1, 17)]),
              (SCENE_B, "Scene B", "OT Scene B", [str(n) for n in range(1, 17)])]
    for k, (index, short, long, enum) in enumerate(params):
        x = 20 + 180 * k
        attrs = param(short, long, 2, enum=enum, initial=0) if enum else param(short, long, 1, initial=0, lo=0, hi=127)
        ui = p.box("live.numbox", x, 1000, 44, 15, numinlets=1, numoutlets=2, outlettype=["", "float"],
                   parameter_enable=1, varname=short.replace(" ", ""), saved_attribute_attributes=attrs)
        p.line(route, ui, k)
        to_bridge = p.obj(f"prepend link {index}", x, 1100, 1, 1, w=110)
        p.line(ui, to_bridge)
        p.line(to_bridge, send)
        to_panel = p.obj(f"prepend val {index}", x, 1130, 1, 1, w=110)
        p.line(ui, to_panel)
        p.line(to_panel, panel)
        # the Bridge's value: shown and stored here without sending it back
        silent = p.obj("prepend set", 400 + 110 * k, 1000, 1, 1)
        p.line(by_index, silent, k)
        p.line(silent, ui)
        shown = p.obj(f"prepend val {index}", 400 + 110 * k, 1030, 1, 1, w=110)
        p.line(by_index, shown, k)
        p.line(shown, panel)

    join_scripts(os.path.join(HERE, PANEL_JS), "model.js", "perfstyle.js", "draw.js", "xfpanel.js", "offline.js")
    desc = ("OT Crossfader — the Octatrack's crossfader and scene A/B, big, as their own automatable parameters. "
            "Needs an Octatrack Bridge in the set: it moves the Bridge's crossfader, which sends CC 48/55/56. Greys out "
            "with the Bridge while the Octatrack is not connected.")
    return p.save(HERE, NAME, desc)


if __name__ == "__main__":
    print("wrote", build())
