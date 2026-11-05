# Octatrack Bridge v0.4 — Max for Live devices for the Octatrack MKII (OCTABAM1 / OS 1.40C)

Three MIDI effects, installed together in `User Library/Presets/MIDI Effects/Max MIDI Effect/Octatrack Bridge`:

- **Octatrack Bridge** (1500 px, or 900 px COMPACT): the Octatrack's face in Live, laid out after the unit
  (elektron.se top view), with every controllable CC as an automatable Live parameter, Push banks and a floating
  PERF window.
- **OT Crossfader** (540 px): just the crossfader and scene A/B, big, on any track. It drives the Bridge; the Bridge face has no crossfader of its own.
- **OT Instrument** (300 px): one Octatrack output (T1–T8, MAIN, CUE as stereo, mono L or mono R) played as a Live
  instrument, in front of Live's **External Instrument**. Proof of concept, see below and
  [docs/OVERBRIDGE_AUDIT.md](docs/OVERBRIDGE_AUDIT.md).

Planned: a modular device set driven by Octatrack.app as the one MIDI engine. See
[docs/M4L_ECOSYSTEM_PLAN.md](docs/M4L_ECOSYSTEM_PLAN.md) and the verified-capability matrix
[docs/HARDWARE_CAPABILITIES.md](docs/HARDWARE_CAPABILITIES.md).

## The Bridge face

| Area | What it does |
|---|---|
| **T1–T4 \| LCD \| T5–T8** | Click a track key to show it. Option-click = mute, Shift-click = solo, Cmd-click = cue. The three LEDs in each key = mute (red), solo (blue), cue (amber); an outline instead of a lit dot means the state was sent but the unit has not sent it back (assumed). |
| **LCD** | Track, page, LEVEL bar, pattern; the page's six knobs with values (drag or scroll them here too); bottom line = what the trigs do. |
| **SRC AMP LFO FX1 FX2 PU** | The page the knobs edit. SRC names are the Flex/Static machine's; FX pages show A–F (the effect type lives on the unit). PU is not a unit page: knobs A/B = the pickup input levels AB / CD (CC 57 / 58). |
| **LEVEL, A B C / CUE, D E F** | The selected track's main level (CC 46), cue level (CC 47) and the page's knobs (CC 16–45). Drag, or scroll (Shift = 10). |
| **Trig keys 1–16** | What they do depends on the layer chosen at bottom right: **MUTE** = mute T1–T8 / cue T1–T8 (CC 49 / 51); **SOLO** = solo T1–T8 (CC 50); **MIDI** = the unit's MIDI tracks 1–8 mute / solo (CC 112–127, AUTO); **PLAY** = track play notes 24–31 / sample trig notes 36–43; **REC** = recorder and pickup notes 60–71 (combo, IN AB, IN CD, SRC3, pickup play/stop, multiply, mute, cue, active track up/down, seq sync, sync+start), then sequencer STOP / START / RESTART (33 / 34 / 35). In A, B, PTN or BANK mode they pick the scene, pattern or bank. |
| **PTN, BANK, A05** | Pattern and bank by Program Change (CC 0 picks A–H / I–P) on the PC channel. |
| **YES / NO / DUMP** | Arm / disarm the selected track's one-shot trigs (CC 52); Option = recorder trigs (CC 53), Shift = all (CC 54). DUMP asks the unit for its values (CC 61). |
| **SYNC strip** (right edge) | RUN lamp (red = Live plays), BPM = Live's tempo (two-way with SYNC BPM), bar.beat, and the unit word: RUNNING / STOPPED (hollow: assumed, the unit never reports its transport), FREE (SYNC RUN off), RESYNC (amber, waiting for the bar), NO UNIT. SYNC RUN sends Start/Stop; RESYNC restarts the unit on the next bar (`device/otsync.js`). |
| **● ▶ ■** | Live's arrangement record, play, stop. **●** is how knob moves get recorded as automation. |
| **PERF** | Opens a floating window (720×260): crossfader with scenes A/B, pattern, BPM, bar.beat, unit word, the eight track mutes (click / drag them there too). Left open, it reopens when the set loads. |
| **COMPACT / WIDE** | 900 px: track keys, LCD, page keys, knobs, trig keys and the SYNC strip, without the left block. Stored with the set and re-sent on load (Live does not save a device's width), so a compact device may show wide for a moment while loading. |
| **CHANNELS** | `T1-8 = CH` sends each track's CCs on its own channel (FIRST…FIRST+7); `AUTO ONLY` sends everything on the AUTO channel, which reaches only the unit's active track. Crossfader and scenes are always sent on AUTO, and heard on every channel (the unit sends them on its lowest audio-track channel). |

## Connection status

Every 2 s the Bridge lists the MIDI ports (Max `[midiinfo]`, inputs and outputs) and looks for the Octatrack's own
USB port (`Elektron Octatrack DPS-1`, matched on "octatrack", any case). If it is missing, the face greys out with a
**NOT CONNECTED** pill. The controls still work, and the face clears on reconnect. A CC or Program Change heard
from the unit in the last 4 s also counts as connected (DIN through another interface). If Max lists no ports at all
inside Live, the track's Live MIDI routing choices are used instead. The OT Crossfader gets the same report over
`otb.link.out` and greys with it (`device/js/connection.js`, `offline.js`).

## Colour language and readability

Shared with the other hardware faces (`device/js/perfstyle.js`): red = playing / sent, green = confirmed / on,
amber = pending, grey = off, and an outline (hollow) for a state the unit cannot confirm. No text below 8.5 px (longer
text is cut with "…"), state words 12 px, BPM 20 px, LEDs r 3.5, keys at least 16 px tall. The faces repaint only
when something they show changes; the shell is a cached 2x image.

## Push banks

Bank 1 follows the panel: the selected track's LEVEL, the page's A–F and CUE LVL (`T3 SRC`), like the unit's knobs.
Then XF SCENES (crossfader, scene A/B, bank, pattern), LEVELS, CUE LVL, MUTES, SOLOS, CUES, MIDI MUTE, MIDI SOLO
(`live.banks`, written by `core.js` on load).

## PLAY / REC notes

They use the unit's STANDARD note map and go out on the selected track's TRIG CH (AUTO in AUTO ONLY mode; track
up/down always on AUTO). **The unit ignores them unless PROJECT > MIDI > CHANNELS has a TRIG CH (or the AUTO
CHANNEL) set and that track's NOTE MAP is STANDARD.** Recorder notes act on the unit's active track.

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

## OT Instrument

A MIDI effect for an Instrument Rack chain: **OT Instrument → External Instrument**. External Instrument owns MIDI
out, the audio return and Live's latency compensation; OT Instrument adds:
- **SOURCE / OUTPUT** from `shared/ot_audio_routing.json`, the one 20-channel map. Pairs are fixed (1-2 … 19-20), so
  2-3 or 8-9 cannot be chosen.
- **MIDI CH**: every note/CC goes out on it (the unit's TRIG CH for that track, or AUTO 10).
- **IN +**: how many inputs come before the OT's channel 1 in Live's input device (0 when Live's input device is
  the Octatrack, 20 when the OT follows the UCX II in an aggregate).
- **Clash check**: instances claim their channels on `otinst.claims` (2 s heartbeat, 5 s expiry). The older claim
  keeps the channels; the newer one shows CLASH and leaves its External Instrument alone.
- **Status**: the Live input to pick. When Live lets it, it sets the External Instrument's Audio From itself (✓ SET).
  That depends on Live exposing External Instrument routing to Max, which is **not verified**. Otherwise it says
  "set Audio From by hand".

Setup: Live's audio input device must contain the Octatrack (see the audit, §3). External Instrument: MIDI To =
*Elektron Octatrack DPS-1*, channel = MIDI CH; Audio From = the input shown.

## Live setup

1. A MIDI track: **Octatrack Bridge**; MIDI To = *Elektron Octatrack DPS-1*, MIDI From = the same, Monitor = In.
2. Any other MIDI track (optional): **OT Crossfader**.
3. Settings › Link, Tempo & MIDI: the Octatrack input needs **Track** on (for the unit's knob moves).

## Build, test, install

```
sh scripts/test.sh                 # build + model/core/panel/perfstyle tests + otsync + patcher checks
sh scripts/install.sh              # build + copy the devices and their scripts into the User Library
node scripts/render_preview.js     # build/preview-*.png, the faces without Max
```

| Path | Role |
|---|---|
| `device/js/model.js` | the MIDI surface as pure rules: parameter layout, names, channels, Program Change, trig modes |
| `device/js/core.js` | parameters ↔ MIDI (built into `otcore.js`) |
| `shared/ot_audio_routing.json`, `device/js/audiorouting.js` | the shared 20-channel map and the mono/stereo/clash rules |
| `device/js/instrument.js` | OT Instrument (built into `otinstrument.js` with the map, by `build_instrument.py`) |
| `device/js/connection.js`, `offline.js` | is the unit connected (pure rules) / the grey NOT CONNECTED veil both faces draw |
| `device/js/perfstyle.js`, `draw.js` | the shared look: colour language, readability floor, widths, bar.beat, unit word / drawing helpers |
| `device/js/panel.js`, `xfpanel.js`, `perf.js` | the three faces (built into `otpanel.js`, `otxfpanel.js`, `otperf.js`) |
| `device/otsync.js` | SYNC: tempo, Start/Stop, RESYNC |
| `device/build_bridge.py`, `build_crossfader.py`, `maxpat.py` | generate the `.maxpat` / `.amxd` files; edit these, never the generated files |
| `ot_import.py`, `ot_scenes.py`, `ot_transfer.py`, `ot_monitor.py`, `ot_routing.py`, `ot_diag.py` | card snapshot import, bank parser, transfer, MIDI monitor, routing model, diagnostics (CLI) |

v0.3's scene-morph preview, MIDI monitor grid and snapshot IMPORT are not in the v0.4 face (git `d6fa86a` has
them); the CLI tools above still work.

**Not verified in Live or on the unit yet.**
