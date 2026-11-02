"""build_bridge.py — generates the Octatrack Bridge device (Max MIDI Effect).

  panel   one jsui (otpanel.js = model.js + perfstyle.js + draw.js + panel.js + offline.js) drawn after the
          Octatrack MKII's face; COMPACT/WIDE sets the device width (setwidth to live.thisdevice, re-sent on load)
  core    js otcore.js (model.js + connection.js + core.js): Live parameters -> CC / Program Change, the unit's CCs ->
          parameters, and whether the unit is connected
  params  317 hidden live.numbox parameters p0..p316, one per controllable CC (model.js order): Live automates and
          records them; core.js reaches each by its scripting name
  sync    js otsync.js: Live's tempo both ways, Start/Stop to the unit, RESYNC on the next bar
  perf    [p OTPerf]: a floating window (otperf.js) with big crossfader/scenes, pattern, BPM, bar.beat and mutes,
          opened by the PERF key through pcontrol; reopened on load when it was left open
  banks   live.banks: Push bank 0 = the selected track's LEVEL, page A-F and CUE LVL; then XF/scenes and mixer rows
  link    [send otb.link.out] / [receive otb.link.in]: the OT Crossfader device on any track
  midi    midiin -> core (and straight through to midiout, so clips on the track still play the unit)
  ports   qmetro -> [midiinfo] every POLL_MS: the port names go to the core, which greys the panel (and the OT
          Crossfader) while the Octatrack's own USB port is missing
"""
import json
import os
import subprocess

from maxpat import HERE, Patch, join_scripts, param

NAME = "Octatrack Bridge"
H = 169
PANEL_JS, CORE_JS, PERF_JS = "otpanel.js", "otcore.js", "otperf.js"
PERF_W, PERF_H = 720, 260
LINK_OUT, LINK_IN = "otb.link.out", "otb.link.in"
POLL_MS = 2000


def model():
    """Parameters (short name, Live name, max, toggle), the panel page / trig layer counts and the two widths straight
    from model.js + perfstyle.js, so the patcher can never disagree with the scripts."""
    code = ("const m=require('./js/model.js');const s=require('./js/perfstyle.js');const a=[];"
            "for(let i=0;i<m.PARAM_COUNT;i++)a.push([m.paramName(i),m.paramLongName(i),m.paramMax(i),m.isToggle(i)]);"
            "console.log(JSON.stringify({params:a,pages:m.PANEL_PAGES.length,layers:m.TRIG_LAYERS.length,"
            "wide:s.WIDE_W,compact:s.COMPACT_W}))")
    return json.loads(subprocess.check_output(["node", "-e", code], cwd=HERE))


def automated(p, i, name, long, hi, toggle, x, y):
    """One controllable CC as a Live parameter (automatable, recorded, no presentation)."""
    if toggle:
        attrs = param(name, long, 2, enum=["off", "on"], initial=0)
    elif hi == 15:
        attrs = param(name, long, 2, enum=[str(n) for n in range(1, 17)], initial=0)
    else:
        attrs = param(name, long, 1, initial=0, lo=0, hi=hi)
    return p.box("live.numbox", x, y, 44, 15, numinlets=1, numoutlets=2, outlettype=["", "float"],
                 parameter_enable=1, varname=f"p{i}", saved_attribute_attributes=attrs)


def stored(p, short, long, lo, hi, initial, x, y):
    """Panel state Live saves with the set but never automates."""
    return p.box("live.numbox", x, y, 44, 15, numinlets=1, numoutlets=2, outlettype=["", "float"],
                 parameter_enable=1, varname=short,
                 saved_attribute_attributes=param(short, long, 1, initial=initial, lo=lo, hi=hi, invisible=1))


def port_scan(p, start, core):
    """Every POLL_MS from load: portscan, each MIDI input and output name as 'port <name>', then portsdone.
    qmetro, not metro: midiinfo and the core run at low priority anyway, and the scan must never cost audio time."""
    on = p.message("1", 140, 260)
    p.line(start, on, 1)
    poll = p.obj(f"qmetro {POLL_MS}", 140, 290, 2, 1, ["bang"])
    p.line(on, poll)
    steps = p.obj("t b b b b", 140, 320, 1, 4, ["bang"] * 4)
    p.line(poll, steps)
    begin, inputs, done = p.message("portscan", 140, 350), p.message("-1", 220, 350), p.message("portsdone", 260, 350)
    info = p.obj("midiinfo", 220, 380, 2, 1)
    p.line(steps, begin, 3)
    p.line(steps, inputs, 2)
    p.line(inputs, info, 0, 1)          # right inlet, -1: the input devices, no umenu 'set'
    p.line(steps, info, 1)              # left inlet, bang: the output devices
    p.line(steps, done, 0)
    names = p.obj("route append", 220, 410, 1, 2)
    p.line(info, names)
    to_core = p.obj("prepend port", 220, 440, 1, 1)
    p.line(names, to_core)
    for msg in (begin, to_core, done):
        p.line(msg, core)


def push_banks(p, core):
    """live.banks for Push: the core writes every bank on init (after getcount) and bank 0 on track / page change."""
    banks = p.obj("live.banks", 600, 400, 1, 1)
    p.line(core, banks, 3)
    count = p.obj("route count", 600, 430, 1, 2)
    p.line(banks, count)
    to_core = p.obj("prepend bankcount", 600, 460, 1, 1, w=120)
    p.line(count, to_core)
    p.line(to_core, core)


def device_width(p, thisdevice, m):
    """COMPACT/WIDE: the stored 'compact' value -> setwidth to live.thisdevice. Live does not save a device's width,
    so the parameter's recall re-sends it on every load. @return the box the stored value goes into."""
    as_int = p.obj("i", 900, 1000, 2, 1, ["int"])
    choose = p.obj("sel 1", 900, 1030, 2, 2, ["bang", ""])
    p.line(as_int, choose)
    narrow, wide = p.message(f"setwidth {m['compact']}", 900, 1060), p.message(f"setwidth {m['wide']}", 1000, 1060)
    p.line(choose, narrow, 0)
    p.line(choose, wide, 1)
    p.line(narrow, thisdevice)
    p.line(wide, thisdevice)
    return as_int


def perf_window(p, m):
    """The floating PERF window: [p OTPerf] holding one jsui (otperf.js). Its loadbang makes the window float before
    it is ever opened (a normal window would knock Live out of full screen). Inlet 0: the panel's messages; inlet 1:
    [pcontrol] (open / close). The stored 'perfwin' value drives pcontrol, so a window left open reopens on load.
    @return (subpatcher box, the box the stored value goes into)"""
    inner = Patch(PERF_W, PERF_H)
    face = inner.box("jsui", 20, 120, PERF_W, PERF_H, pres=[0, 0, PERF_W, PERF_H], filename=PERF_JS,
                     parameter_enable=0, border=0, numinlets=1, numoutlets=1, outlettype=[""], varname="perf")
    feed = inner.box("inlet", 20, 20, 30, 30, numinlets=0, numoutlets=1, outlettype=[""], comment="panel messages")
    inner.box("inlet", 80, 20, 30, 30, numinlets=0, numoutlets=1, outlettype=[""], comment="pcontrol")
    out = inner.box("outlet", 20, 420, 30, 30, numinlets=1, numoutlets=0, comment="ui <i> <v>")
    inner.line(feed, face)
    inner.line(face, out)
    float_it = inner.message("window flags float, window flags nozoom, window exec", 300, 60)
    boot = inner.obj("loadbang", 300, 20, 1, 1, ["bang"])
    window = inner.obj("thispatcher", 300, 100, 1, 2, ["", ""])
    inner.line(boot, float_it)
    inner.line(float_it, window)
    sub = p.subpatcher("OTPerf", inner, 760, 700, 2, 1)
    control = p.obj("pcontrol", 760, 670, 1, 1)
    p.line(control, sub, 0, 1)
    as_int = p.obj("i", 760, 580, 2, 1, ["int"])
    choose = p.obj("sel 1", 760, 610, 2, 2, ["bang", ""])
    p.line(as_int, choose)
    show, hide = p.message("open", 760, 640), p.message("close", 820, 640)
    p.line(choose, show, 0)
    p.line(choose, hide, 1)
    p.line(show, control)
    p.line(hide, control)
    return sub, as_int


def build():
    m = model()
    W = m["wide"]
    p = Patch(W, H)
    panel = p.box("jsui", 20, 700, W, H, pres=[0, 0, W, H], filename=PANEL_JS, parameter_enable=0, border=0,
                  numinlets=1, numoutlets=1, outlettype=[""], varname="panel")
    core = p.obj(f"js {CORE_JS}", 20, 400, 2, 4, w=120)
    sync = p.obj("js otsync.js", 400, 400, 1, 4, w=110)
    midiin = p.obj("midiin", 20, 300, 1, 1, ["int"])
    midiout = p.obj("midiout", 20, 470, 1, 0, [])
    p.line(midiin, core, 0, 1)
    p.line(midiin, midiout)
    p.line(core, midiout, 0)
    p.line(sync, midiout, 0)
    p.line(core, panel, 1)

    # lifecycle: init both scripts, then ask the core for every value (the panel may load after the recall)
    thisdevice = p.obj("live.thisdevice", 20, 200, 1, 3, ["bang", "int", "int"], w=100)
    start = p.obj("t b b b", 20, 230, 1, 3, ["bang"] * 3)
    p.line(thisdevice, start)
    p.line(thisdevice, panel)
    init = p.message("init", 20, 260)
    hello = p.message("hello", 80, 260)
    p.line(start, hello, 0)
    p.line(start, init, 2)
    p.line(init, core)
    p.line(init, sync)
    p.line(hello, core)
    port_scan(p, start, core)
    push_banks(p, core)

    # link to the OT Crossfader device
    link_out = p.obj(f"send {LINK_OUT}", 200, 470, 1, 0, [])
    p.line(core, link_out, 2)
    link_in = p.obj(f"receive {LINK_IN}", 200, 340, 0, 1)
    p.line(link_in, core)

    # sync script: BPM display and status into the panel, RESYNC asks the core to resend
    sync_route = p.obj("route set", 400, 440, 1, 2)
    p.line(sync, sync_route, 1)
    p_bpm = p.obj("prepend bpm", 400, 470, 1, 1)
    p.line(sync_route, p_bpm)
    p.line(p_bpm, panel)
    p.line(sync, core, 2)
    status_route = p.obj("route set resync", 520, 440, 1, 3)
    p.line(sync, status_route, 3)
    p_status = p.obj("prepend syncstatus", 520, 470, 1, 1, w=120)
    p.line(status_route, p_status)
    p.line(p_status, panel)
    p_resync = p.obj("prepend resync", 660, 470, 1, 1)
    p.line(status_route, p_resync, 1)
    p.line(p_resync, panel)

    # the 317 controllable CCs
    for i, (name, long, hi, toggle) in enumerate(m["params"]):
        x, y = 20 + 120 * (i % 12), 1100 + 50 * (i // 12)
        ui = automated(p, i, name, long, hi, toggle, x, y)
        pre = p.obj(f"prepend p {i}", x, y + 22, 1, 1, w=80)
        p.line(ui, pre)
        p.line(pre, core)

    perf, perf_in = perf_window(p, m)

    # panel state (stored, not automated): where it goes besides echoing back into the panel
    settings = [("track", "Track", 0, 7, 0, (core, "sel")), ("page", "Page", 0, m["pages"] - 1, 0, (core, "setpage")),
                ("layer", "TrigLayer", 0, m["layers"] - 1, 0, None),
                ("compact", "Compact", 0, 1, 0, (device_width(p, thisdevice, m), None)),
                ("perfwin", "PerfWindow", 0, 1, 0, (perf_in, None)),
                ("syncbpm", "SyncBPM", 0, 1, 1, (sync, "link")), ("syncrun", "SyncRun", 0, 1, 0, (sync, "run")),
                ("chmode", "ChMode", 0, 1, 0, (core, "chmode")), ("first", "FirstCh", 1, 9, 1, (core, "first")),
                ("auto", "AutoCh", 1, 16, 10, (core, "auto")), ("pcch", "PCCh", 1, 16, 9, (core, "pcch"))]
    actions = [("ui", core), ("act", core), ("note", core), ("bpm", sync)]
    fixed = len(actions) + 1                            # + realign
    route = p.obj("route " + " ".join([a[0] for a in actions] + ["realign"] + [s[0] for s in settings]), 20, 900, 1,
                  len(settings) + fixed + 1, w=620)
    p.line(panel, route)
    p.line(perf, route)
    for k, (sel, target) in enumerate(actions):
        pre = p.obj(f"prepend {sel}", 20 + 80 * k, 940, 1, 1)
        p.line(route, pre, k)
        p.line(pre, target)
    realign = p.message("realign", 20 + 80 * len(actions), 940)
    p.line(route, realign, len(actions))
    p.line(realign, sync)
    for k, (sel, short, lo, hi, initial, target) in enumerate(settings):
        x = 20 + 130 * k
        ui = stored(p, short, short, lo, hi, initial, x, 1000)
        p.line(route, ui, fixed + k)
        echo = p.obj(f"prepend param {sel}", x, 1030, 1, 1, w=120)
        p.line(ui, echo)
        p.line(echo, panel)
        if target and target[1]:
            fwd = p.obj(f"prepend {target[1]}", x, 1060, 1, 1)
            p.line(ui, fwd)
            p.line(fwd, target[0])
        elif target:
            p.line(ui, target[0])

    # the PERF window hears everything the panel hears
    for line in list(p.lines):
        src, dst = line["patchline"]["source"], line["patchline"]["destination"]
        if dst == [panel, 0]:
            p.line(src[0], perf, src[1], 0)

    join_scripts(os.path.join(HERE, PANEL_JS), "model.js", "perfstyle.js", "draw.js", "panel.js", "offline.js")
    join_scripts(os.path.join(HERE, PERF_JS), "model.js", "perfstyle.js", "draw.js", "perf.js", "offline.js")
    join_scripts(os.path.join(HERE, CORE_JS), "model.js", "connection.js", "core.js")
    desc = ("Octatrack Bridge — the Octatrack MKII's face in Live: T1-T8, the LCD, SRC/AMP/LFO/FX1/FX2 pages, LEVEL "
            "and knobs A-F, the crossfader with scenes A/B, 16 trig keys (mute/cue, scene, pattern, bank pick), "
            "transport and SYNC. Every controllable CC is an automatable Live parameter: 30 page knobs, level, cue "
            "level, mute, solo, cue and pickup levels per track, crossfader, scene slots, MIDI-track mute/solo, "
            "bank and pattern. The unit's own knob moves update the parameters (record them with REC). Nothing is "
            "sent on load. The face greys out while the Octatrack's USB MIDI port is missing.")
    return p.save(HERE, NAME, desc)


if __name__ == "__main__":
    print("wrote", build())
