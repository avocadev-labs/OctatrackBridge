# OT Bridge v0.2 — Max for Live device for the Octatrack MKII (OCTABAM1 / OS 1.40C)

Folder: `~/Desktop/Octatrack Bridge/`. Installed device: `User Library/Presets/MIDI Effects/Max MIDI Effect/OT Bridge/OT Bridge.amxd` (+ `otbridge.js`, which must stay beside the .amxd). No firmware was rebuilt or flashed.

## The mode rule, which shapes the whole design

The Octatrack has two mutually exclusive USB roles:

| Mode | What works | What does not |
|---|---|---|
| **Normal playing mode** | 20-channel USB audio, USB MIDI in/out, the sequencer, this device | the CF card is **not** visible to the Mac |
| **USB DISK MODE** | the card mounts as a disk, so project files can be copied | **performance stops**; it is a transfer mode, not a playing mode |

**OT Bridge runs entirely in normal playing mode and never touches the card.** Scene data is imported *beforehand* as a snapshot (below). Nothing in the device opens the card, and the preview keeps working with the card absent, which is the normal case during a performance.

## What the device does

| Control | MIDI | Notes |
|---|---|---|
| **Crossfader** (horizontal, mouse-draggable, automatable, MIDI-mappable) | CC 48, 0–127 | 0 = full Scene A, 127 = full Scene B |
| **Scene A / Scene B** menus 1–16 (automatable, mappable) | CC 55 / CC 56, value = scene − 1 (0–15) | the firmware clamps values above 15 to scene 16 |
| **Ch**, default **10** | channel 1–16 | must be an audio-track trig channel **or** the auto channel. In the current project `EZBT_2FF_116` every trig channel is OFF and the auto channel is **10**, so 10 is the only value that reaches the unit. The unit's own crossfader/scene **transmit** path additionally needs one trig channel set that no MIDI track uses. |
| **SEND TO OCTATRACK** | pushes all three values now | the only route out before the device arms |
| **IMPORT SNAPSHOT…** | — | pick a different snapshot's `*.otbridge.json`; the newest is auto-loaded at startup |
| **Bank / Ptn** | — | which pattern's Part the preview uses. **Follow PC** sets them from incoming Program Change (PROG CH SEND is already on, channel 9) |

**Transmission policy.** Nothing is sent when the device loads, when the Live set loads, or when a preset is restored. 0.8 s after loading the device arms itself; from then on a UI move, automation, or a MIDI-mapped controller sends each changed value once. Values the unit reports are written into the UI with `set` (no output), and our own CCs arriving back from the unit are recognised and dropped once, so there is no echo loop.

## Parameter visualization and where the numbers come from

Three provenances, kept apart in the interface and never mixed:

| Label | Meaning | Source |
|---|---|---|
| **HW** line | values the Octatrack actually reported | CC 48/55/56 on the device channel, Program Change with bank select |
| **LOCAL** line, marked `ui` / `hw` / `snapshot` | this device's own control values and where each came from | the UI, the hardware, or the snapshot's Part assignment |
| **Preview @xf** column | **calculated**, never reported by hardware | snapshot scene locks + the firmware's morph rule |

**Why calculation is unavoidable.** The crossfader morph runs every DSP frame inside the frame builder, on a ping-pong *copy* of the parameter words; the live parameter words are never modified. The CC 61 dump, stock CC OUT and the CC FEEDBACK module all read the **Part**, never the morphed copy. So no firmware, present or added, can report morphed values over MIDI. Visualization has to be computed, which is why the snapshot exists.

**The rule applied**, from the firmware: `A·(127−xf)/127 + B·xf/127`, with the Part value standing in on an unlocked side, over page-1 slots only. Deliberate exceptions, not guesses:

- **XVOL** (AMP slot 6) uses a separate equal-power path. Shown as "see note", never given a linear number.
- **STRT / LEN / RATE** take a separate route with the same interpolation but rounding by the unit. Labelled "unit rounds".
- **LEVEL (XLV)** scene locks are not in the parsed block, so they are absent rather than invented.
- A lock on a slot whose effect is now NONE shows as an empty slot.
- Page 2 (SETUP) cannot be scene-locked at all on this firmware, so it never appears.

With no snapshot loaded the crossfader and scene controls keep working and the grid says **"parameter details unavailable"**.

## SYNC zone (right edge, otsync.js)

- **BPM box**: shows Live's tempo. With **SYNC BPM** on (default), changing it sets Live's tempo.
- **SYNC RUN** (default off): Live's play/stop sends MIDI Start / Continue / Stop to the Octatrack from this device.
  Leave it off when Live's own MIDI Sync is on for the Octatrack port, or every Start arrives twice.
- **RESYNC**: resends crossfader + scenes, then Stop + Start on Live's next bar line (Stop alone while stopped).
- The Octatrack only acts on Start/Stop with **TRANSPORT RECEIVE** on (MIDI > SYNC); it was off in the projects
  read on 2026-10-24.
- Labels and controls are 2 pt larger than v0.3 (FONT_BUMP in the build script).
- Tests: `node tests/otsync_test.js`.

## Importing a snapshot (the DISK MODE round trip)

A snapshot is the card's **autosaved** state at capture time. It is **not** the unit's live unsaved state, and edits made on the Octatrack afterwards are not in it. The device shows the capture time and flags the snapshot as possibly stale after 24 hours.

Six projects were captured on 2026-10-24 at 16:35 into `~/Music/Music Production/Hardware/Octatrack Bridge/snapshots/`, hashed, and `EZBT_2FF_116` verified byte-identical against the card. For a fresh capture later:

1. **Stop playback and recording** on the Octatrack (STOP twice) and stop Live's transport.
2. On the unit: **PROJECT > SYSTEM > USB DISK MODE**, then ENTER/YES. The card appears as `MICROCTA`.
3. On the Mac: `python3 "~/Desktop/Octatrack Bridge/ot_import.py" snap` (or `snap "<project name>"`). It copies bank files read-only, hashes each one, checks sizes, and builds the preview JSON **from the local copy**.
4. `python3 ot_import.py current "<project>"` to point the device at it.
5. Eject `MICROCTA` in Finder, then leave USB DISK MODE on the unit and return to normal playing mode.
6. Reload the device in Live, or press **IMPORT SNAPSHOT…**.

`ot_import.py status` lists snapshots with ages and staleness. `ot_import.py verify <project>` re-hashes the card against the newest snapshot, which needs DISK MODE and tells you whether a re-import is due.

## Live setup

1. Audio: keep the existing Aggregate Device (UCX II + Octatrack DPS-1, 44.1 kHz). This device sends no audio and does not touch it. **Caution:** an Octatrack aggregated with a second interface has been seen to cause buffer jumps; if the stream misbehaves run the Octatrack as the sole device, or keep the whole session at 44.1 kHz with the UCX II as clock source and drift correction on the Octatrack.
2. Create a MIDI track and drop **OT Bridge** on it.
3. *MIDI From*: `Elektron Octatrack DPS-1`, channel = the device's Ch. Monitor **In**. This carries feedback.
4. *MIDI To*: `Elektron Octatrack DPS-1`, same channel. Nothing else on this track may address the Octatrack port.
5. Octatrack, for feedback: PROJECT > MIDI > CONTROL > **AUDIO CC OUT = INT+EXT** (currently INT, so the unit transmits nothing) and one **TRIG CHANNEL** set. AUDIO CC IN is already on.
6. Do not also enable the Octatrack port as a Live *Remote* surface for CC 48/55/56 on the device's channel, or Live will remote-map and feed the device at once.

## Testing without hardware

```bash
~/.claude/jobs/ba686aeb/tmp/midienv/bin/python "~/Desktop/Octatrack Bridge/ot_diag.py" virtual "OT Bridge Test"
```

opens a virtual MIDI destination; set the track's *MIDI To* to it and move the controls to see every message in the terminal. Offline suites: `node tests/otbridge_test.js` (41 checks: arm gating, echo suppression, running status, Program Change with bank select, morph maths, snapshot provenance, staleness, no-snapshot fallback) and `node tests/autoload_test.js` (7 checks: auto-load, grid population, zero MIDI on load).

## Files

| File | Role |
|---|---|
| `OT Bridge.amxd` / `.maxpat` | the device; rebuild with `build_otbridge.py` |
| `otbridge.js` | device core: MIDI, echo suppression, snapshot, morph preview |
| `ot_import.py` | **snapshot import** from the card (DISK MODE), hashing, staleness, `current` pointer |
| `ot_scenes.py` | bank-file parser (scenes, machines, FX ids, page-1 values); read-only |
| `ot_diag.py` | MIDI/USB diagnostics CLI and virtual test port |
| `tests/` | the two node suites |

## Limitations in v0.2

- **The preview is snapshot-based, so it can be stale.** There is no live scene-lock read on any firmware; see the diagnostics file for the evidence.
- 7-bit resolution; one channel; the device does not pass other MIDI through.
- Scene content cannot be edited from Live, only selected and morphed.
- XVOL and XLV locks are not previewed; page 2 cannot be scene-locked.
- The device cannot know which Part is playing unless PROG CH SEND is on, or you set Bank/Ptn by hand.
- Hardware feedback is off until AUDIO CC OUT includes EXT **and** a trig channel is set.
- The snapshot auto-load path was tested offline with a shimmed file reader; Max's own file resolution inside Live has not been exercised yet. If auto-load fails, **IMPORT SNAPSHOT…** always works.
