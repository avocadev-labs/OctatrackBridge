# Octatrack Bridge v0.4 — Max for Live devices for the Octatrack MKII (OCTABAM1 / OS 1.40C)

Two MIDI effects, installed together in `User Library/Presets/MIDI Effects/Max MIDI Effect/Octatrack Bridge`:

- **Octatrack Bridge** (1500 px): the Octatrack's face in Live, laid out after the unit (elektron.se top view), with
  every controllable CC as an automatable Live parameter.
- **OT Crossfader** (540 px): just the crossfader and scene A/B, big, on any track. It drives the Bridge.

## The Bridge face

| Area | What it does |
|---|---|
| **T1–T4 \| LCD \| T5–T8** | Click a track key to show it. Option-click = mute, Cmd-click = cue. Red/amber dots under each key = muted/cued. |
| **LCD** | Track, page, LEVEL bar, pattern; the page's six knobs with values (drag or scroll them here too); bottom line = scenes, crossfader, what the trigs do. |
| **SRC AMP LFO FX1 FX2** | The page the knobs edit. SRC names are the Flex/Static machine's; FX pages show A–F (the effect type lives on the unit). |
| **LEVEL, A B C / CUE, D E F** | The selected track's main level (CC 46), cue level (CC 47) and the page's knobs (CC 16–45). Drag, or scroll (Shift = 10). |
| **Crossfader, A, B** | Drag anywhere on the strip (CC 48). Click **A** or **B**, then a trig key picks the scene for that slot (CC 55 / 56). |
| **Trig keys 1–16** | Mute T1–T8 / cue T1–T8 (CC 49 / 51). In A, B, PTN or BANK mode they pick the scene, pattern or bank. |
| **PTN, BANK, A05** | Pattern and bank by Program Change (CC 0 picks A–H / I–P) on the PC channel. |
| **YES / NO / DUMP** | Arm / disarm the selected track's one-shot trigs (CC 52); Option = recorder trigs (CC 53), Shift = all (CC 54). DUMP asks the unit for its values (CC 61). |
| **SYNC** | BPM = Live's tempo (two-way with SYNC BPM); SYNC RUN sends Start/Stop; RESYNC restarts the unit on the next bar (`device/otsync.js`). |
| **● ▶ ■** | Live's arrangement record, play, stop. **●** is how knob moves get recorded as automation. |
| **CHANNELS** | `T1-8 = CH` sends each track's CCs on its own channel (FIRST…FIRST+7); `AUTO ONLY` sends everything on the AUTO channel, which reaches only the unit's active track. Crossfader and scenes always use AUTO. |

## Connection status

Every 2 s the Bridge lists the MIDI ports (Max `[midiinfo]`, inputs and outputs) and looks for the Octatrack's own
USB port (`Elektron Octatrack DPS-1`, matched on "octatrack", any case). If it is missing, the face greys out with a
**NOT CONNECTED** pill. The controls still work, and the face clears on reconnect. A CC or Program Change heard
from the unit in the last 4 s also counts as connected (DIN through another interface). If Max lists no ports at all
inside Live, the track's Live MIDI routing choices are used instead. The OT Crossfader gets the same report over
`otb.link.out` and greys with it (`device/js/connection.js`, `offline.js`).

## Automation (317 parameters)

Per track (×8): SRC/AMP/LFO/FX1/FX2 A–F, LEVEL, CUE LVL, MUTE, SOLO, CUE, PU AB, PU CD. Global: XFADE, SCENE A,
SCENE B, MIDI 1–8 MUTE/SOLO (CC 112–127), BANK, PATTERN. Names read like `T3 SRC B` in Live's automation chooser.

- A change from the panel, Live, automation or a mapped controller is sent to the unit (nothing on load or recall).
- A knob turned **on the unit** updates the parameter and is not echoed back, so with **●** (or Live's arrangement
  record) on, the unit's own moves are recorded as automation.

**On the Octatrack** (PROJECT > MIDI): CONTROL > AUDIO CC IN on; AUDIO CC OUT = INT+EXT for the unit's moves to reach
Live; CHANNELS > TRIG CH T1–T8 = 1–8 (or FIRST…) for per-track automation; AUTO CHANNEL = the Bridge's AUTO (10);
SYNC > PROG CH RECEIVE on (channel = the Bridge's PC) for patterns; TRANSPORT RECEIVE on for SYNC RUN / RESYNC.
In the projects read on 2026-10-24 every TRIG CH was OFF and AUDIO CC OUT was INT only.

## OT Crossfader

Its XFade / Scene A / Scene B are its own automatable parameters. Moves go to the Bridge (Max `send otb.link.in`),
which sends the CCs; the Bridge's own changes come back (`otb.link.out`) and are shown without being resent. The
**A** / **B** keys snap the fader to that side. It needs one Bridge in the set (one pair per set).

## Live setup

1. A MIDI track: **Octatrack Bridge**; MIDI To = *Elektron Octatrack DPS-1*, MIDI From = the same, Monitor = In.
2. Any other MIDI track (optional): **OT Crossfader**.
3. Settings › Link, Tempo & MIDI: the Octatrack input needs **Track** on (for the unit's knob moves).

## Build, test, install

```
sh scripts/test.sh                 # build + model/core/panel tests + otsync + patcher checks
sh scripts/install.sh              # build + copy both devices and their scripts into the User Library
node scripts/render_preview.js     # build/preview-*.png, the faces without Max
```

| Path | Role |
|---|---|
| `device/js/model.js` | the MIDI surface as pure rules: parameter layout, names, channels, Program Change, trig modes |
| `device/js/core.js` | parameters ↔ MIDI (built into `otcore.js`) |
| `device/js/connection.js`, `offline.js` | is the unit connected (pure rules) / the grey NOT CONNECTED veil both faces draw |
| `device/js/panel.js`, `xfpanel.js` | the two faces (built into `otpanel.js`, `otxfpanel.js`) |
| `device/otsync.js` | SYNC: tempo, Start/Stop, RESYNC |
| `device/build_bridge.py`, `build_crossfader.py`, `maxpat.py` | generate the `.maxpat` / `.amxd` files; edit these, never the generated files |
| `ot_import.py`, `ot_scenes.py`, `ot_transfer.py`, `ot_monitor.py`, `ot_routing.py`, `ot_diag.py` | card snapshot import, bank parser, transfer, MIDI monitor, routing model, diagnostics (CLI) |

v0.3's scene-morph preview, MIDI monitor grid and snapshot IMPORT are not in the v0.4 face (git `d6fa86a` has
them); the CLI tools above still work.

**Not verified in Live or on the unit yet.**
