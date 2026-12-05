# Octatrack hardware capabilities: feasibility matrix

Unit: Octatrack MKII on **OCTABAM1** (stock OS 1.40C + the Octabam USB module only: no CC FEEDBACK, CC MAP, BRAIN
or MIDI SCENES). This file is the gate for the M4L ecosystem in [M4L_ECOSYSTEM_PLAN.md](M4L_ECOSYSTEM_PLAN.md):
nothing is built on a row until its class allows it. Update a row only from a hardware test, and write the date.

## Classes

| Class | Meaning |
|---|---|
| **HW-CTRL ✓** | Verified hardware MIDI control: a message we sent changed the unit, observed on this unit. |
| **HW-FB ✓** | Verified hardware MIDI feedback: the unit sent it and we received it on the Mac. |
| **SW** | Software-side functionality only: computed or stored on the Mac (engine, Live, card snapshot). |
| **INVESTIGATE** | Requires investigation. *Doc* = in the Elektron manual 1.40 App. C or the octabam disassembly, never tested here. *Unk* = sources disagree or are silent. |
| **NO** | Not supported by the Octatrack MIDI implementation (no message exists on OCTABAM1). |

Each row gets a **Control** class (Mac → unit) and a **Feedback** class (unit → Mac).

## What is actually verified today (2026-11-05)

Only these are observed on the unit:
- USB audio (20 ch out, 44.1 kHz) and the USB MIDI port "Elektron Octatrack DPS-1" enumerate. This was seen on 10-24, and a replug went from FULL to HIGH speed. That covers enumeration only: audio streaming and recording in a Live set have not been checked.
- USB audio streams outside Live (2026-11-05): a CoreAudio capture of all 20 channels gave a distinct floor per pair (T1 silent, T5–T7 −91 dB, MAIN −79 dB, MAIN L/R corr 0.003). Recording inside a Live set (G13) is still open: Live's input device is the UCX II, see [OVERBRIDGE_AUDIT.md](OVERBRIDGE_AUDIT.md) §3.
- The unit sends MIDI clock, including while stopped: about 142 BPM on 10-24, about 140 on 11-02, about 116 on 11-05.
- The unit sends Start / Continue / Stop with TRANSPORT SEND on (11-05).
- The unit sends notes from its MIDI tracks (ch 1 note 48, 11-05).
- CC 48 crossfader from Max for Live over USB moves the unit's crossfader. This is a user report from 11-05; which end of the fader is scene A is still unknown.

**Zero CCs have ever been received from the unit.** The project as read on 10-24 has every TRIG CH OFF, AUDIO CC OUT =
INT only and PROG CH / CLOCK / TRANSPORT RECEIVE off. Under those settings no per-track CC can be sent or received,
except through the AUTO channel (10). Most rows below stay INVESTIGATE until [Hardware gate](#hardware-gate) runs.

Hard limits (Doc, consistent across manual, disassembly and community; treat as NO unless a test contradicts them):
- No SysEx except OS upgrade over DIN. No parameter dump, no identity request, no NRPN.
- No waveform, sample-list or sample-data transfer over MIDI.
- Only page-1 knobs (SRC/AMP/LFO/FX1/FX2, CC 16–45) are reachable. SETUP pages and FX page 2 are not; CC MAP is not in OCTABAM1.
- No message reports a part, p-locks, LFO values or the *morphed* scene values. The morph runs on a DSP-side copy.
- Nothing is transmitted on a part or project change. A pattern change sends only PC (Doc, untested).
- USB DISK MODE (card access) and normal playing are mutually exclusive, and DISK MODE cannot be entered remotely
  (verified 10-25). Card data is therefore always a **snapshot**, never live state.

## 1. OT Track Control

| Parameter / action | MIDI | Control | Feedback | Notes |
|---|---|---|---|---|
| Target track T1–T8 (fixed mode) | — | SW | SW | Chooses which TRIG CH the device addresses. |
| Follow selected track: engine/device selection | — | SW | SW | Shared selection in the engine. |
| Follow selected track: unit's active track | none | NO | INVESTIGATE (Unk) | No message reports it. It may be *inferred* from which channel a knob-turn CC arrives on, but only after a turn. |
| Move unit's active track up/down | note 68/69 on AUTO | INVESTIGATE (Doc) | NO | Fire-and-forget: the result is not reported. |
| Mute | CC 49 | INVESTIGATE (Doc) | INVESTIGATE (Doc) | The unit transmits mute only from the MIXER page; QUICK MUTE never sends it. |
| Solo / Cue | CC 50 / 51 | INVESTIGATE (Doc) | INVESTIGATE (Doc) | Same rule as mute. |
| Track level | CC 46 | INVESTIGATE (Doc) | INVESTIGATE (Unk) | TX is listed in the manual but not found in the disassembly. |
| Cue level | CC 47 | INVESTIGATE (Doc) | INVESTIGATE (Doc) | |
| Trigger track (plays the trig) | note 24–31 | INVESTIGATE (Doc) | INVESTIGATE (Doc) | Needs AUDIO NOTE IN = STANDARD. TX comes from TRIG keys in TRACKS mode with NOTE OUT EXT. |
| Trigger sample | note 36–43 | INVESTIGATE (Doc) | INVESTIGATE (Doc) | |
| Chromatic play of active track | note 72–96 | INVESTIGATE (Doc) | INVESTIGATE (Doc) | Velocity handling is unknown. |
| Track arm / recorder arm / all arm | CC 52 / 53 / 54 | INVESTIGATE (Doc) | INVESTIGATE (Unk) | |
| Pickup input level AB / CD | CC 57 / 58 | INVESTIGATE (Doc) | NO | Receive-only. |
| Load state on open (dump) | CC 61 = 0 | INVESTIGATE (Unk) | INVESTIGATE (Unk) | Never validly tested. Reply contents, order and whether the unit must be playing are all unknown. |
| Machine type, slot, sample name | none | NO | NO | Use a card snapshot for display (SW, may be stale). |
| Sent vs confirmed indicator | — | SW | SW | Already in the app (`OctaRemoteState.confirmed`) and in the Bridge (`heard`). |

## 2. OT Sample Editor

| Parameter / action | MIDI | Control | Feedback | Notes |
|---|---|---|---|---|
| SRC page A–F (Flex/Static: PTCH STRT LEN RATE RTRG RTIM) | CC 16–21 | INVESTIGATE (Doc) | INVESTIGATE (Doc) | The meaning of each slot depends on the machine type, which is not readable over MIDI. |
| Machine type (Flex/Static/Thru/Neighbor/Pickup) | none | NO | NO | Read from snapshot (SW). |
| Assign or load a sample into a slot | none | NO | NO | |
| Play a slot by note (SLOTS note map) | note N → slot N+1 | INVESTIGATE (Doc) | NO | Changes the unit's NOTE IN map, a global setting. |
| Play slices (SLICES note map) | notes 12–75 | INVESTIGATE (Doc) | NO | Same global-setting caveat. |
| SRC SETUP (loop, slice on/off, length/rate mode, timestretch) | none | NO | NO | |
| Waveform display | none | NO | NO | SW: draw from local WAV copies (snapshot or the app's SAMPLER files). |
| Trim / loop / slice markers | none | NO | NO | SW, offline: edit `.ot` / `markers.work` on the Mac, then write to the card in DISK MODE (stops performance). |
| Start/length overlay on the waveform | — | SW | SW | Computed from the last sent CC 17/18 and the local file. Correct only if the snapshot matches the unit. |
| Slice-chain build + WAV/.ot export | — | SW | SW | Already exists in the app's SAMPLER tab. |

## 3. OT Sound Designer (AMP / LFO / FX1 / FX2)

| Parameter / action | MIDI | Control | Feedback | Notes |
|---|---|---|---|---|
| AMP A–F | CC 22–27 | INVESTIGATE (Doc) | INVESTIGATE (Doc) | Knob-turn TX needs AUDIO CC OUT EXT and a TRIG CH that no MIDI track uses. CC 25 = VOL. |
| LFO A–F (speed/depth 1–3) | CC 28–33 | INVESTIGATE (Doc) | INVESTIGATE (Doc) | |
| FX1 A–F | CC 34–39 | INVESTIGATE (Doc) | INVESTIGATE (Doc) | Meaning depends on the FX type. |
| FX2 A–F | CC 40–45 | INVESTIGATE (Doc) | INVESTIGATE (Doc) | |
| FX type select, LFO setup (target/wave/mult), AMP SETUP | none | NO | NO | |
| FX page 2 | none on OCTABAM1 | NO | NO | Would need the CC MAP remix. |
| FX-type-aware knob labels | — | SW | SW | Labels come from the snapshot FX id. Generic labels are used when there is no snapshot. |
| LFO/p-lock-modulated live value | none | NO | NO | The unit reports the Part value, never the modulated one. |

## 4. OT Pattern & Bank

| Parameter / action | MIDI | Control | Feedback | Notes |
|---|---|---|---|---|
| Select pattern (A–H) | CC 0 = 0 then PC | INVESTIGATE (Doc) | INVESTIGATE (Doc) | Needs PROG CH RECEIVE (was OFF). The change is queued per CHAIN AFTER. The formula comes from community sources, not the 1.40 manual. |
| Select bank I–P | CC 0 = 1 then PC | INVESTIGATE (Unk) | INVESTIGATE (Unk) | Whether the unit also sends CC 0 is unknown. |
| Report pattern change | PC on PROG CH SEND (ch 9) | — | INVESTIGATE (Doc) | Never seen, because nobody changed pattern during a capture. |
| Current pattern when the device opens | none | NO | NO | SW: `project.work` [STATES] from the snapshot (stale), then PC once one arrives. |
| Part select / part reload / save | none | NO | NO | A part follows its linked pattern. |
| Queued-pattern / chain display | — | SW | SW | Engine model, using the CHAIN AFTER setting from the snapshot. |
| Pattern length, scale, per-pattern tempo | none | NO | NO | |

## 5. OT Mixer

| Parameter / action | MIDI | Control | Feedback | Notes |
|---|---|---|---|---|
| T1–T8 level | CC 46 | INVESTIGATE (Doc) | INVESTIGATE (Unk) | |
| T1–T8 cue level | CC 47 | INVESTIGATE (Doc) | INVESTIGATE (Doc) | |
| Mute / solo / cue | CC 49 / 50 / 51 | INVESTIGATE (Doc) | INVESTIGATE (Doc) | Values are absolute: 0 = off, 1–127 = on. |
| Balance | CC 8 | INVESTIGATE (Doc) | NO | Receive-only alias. |
| Level alias | CC 7 | INVESTIGATE (Doc) | NO | Receive-only. |
| MIDI tracks 1–8 mute / solo | CC 112–119 / 120–127 on AUTO | INVESTIGATE (Doc) | INVESTIGATE (Unk) | |
| Pickup AB / CD input level | CC 57 / 58 | INVESTIGATE (Doc) | NO | |
| MAIN / CUE master volume, MIX page (DIR, input gains) | none | NO | NO | |
| Per-track meters | — | SW | SW | Only from OctaBAM USB audio (ch 1–16). Streaming in Live is not verified, so this is INVESTIGATE until checked. The tap is PRE: post-FX, pre-LEVEL/mute/crossfader, so meters ignore mute and level. |

## 6. OT Crossfader & Scenes

| Parameter / action | MIDI | Control | Feedback | Notes |
|---|---|---|---|---|
| Crossfader position | CC 48 (AUTO) | **HW-CTRL ✓** (user, 11-05) | INVESTIGATE (Doc) | The fader end that equals scene A is unknown (the disassembly suggests the value is stored as 127−v). Reportedly ignored while the unit is in [MIDI] mode. TX goes out on the lowest audio-track channel that no MIDI track uses, so it is impossible with every TRIG CH OFF. |
| Scene A / B select | CC 55 / 56 | INVESTIGATE (Unk) | INVESTIGATE (Doc) | Range 0–15. Whether scene 1 is sent as 0 or 1 disagrees between sources (engine has `octaRemoteSceneOffset`). |
| Echo of a received CC 48/55/56 | — | — | INVESTIGATE (Unk) | Decides the echo-guard design. |
| Morphed-value preview | none | NO | NO | SW: computed from snapshot scenes (`ot_scenes.py`): `A·(127−xf)/127 + B·xf/127`, unlocked side = Part value, page 1 only. |
| Scene editing (add/remove locks), scene mute | none | NO | NO | |
| Which scenes have locks (dot on a scene key) | — | SW | SW | From the snapshot (stale). |

## 7. OT Transport & Sync

| Parameter / action | MIDI | Control | Feedback | Notes |
|---|---|---|---|---|
| Clock from the unit | F8 | — | **HW-FB ✓** | Runs continuously, including while stopped. Useful as a liveness probe. |
| BPM readout from the unit's clock | F8 | — | **HW-FB ✓** (derived) | Already in `TransportState`. |
| Start / Continue / Stop from the unit | FA / FB / FC | — | **HW-FB ✓** (11-05) | Needs TRANSPORT SEND. |
| Live follows the unit's clock | F8 into Live | — | INVESTIGATE | The clock arrives, but Live ignores it while the input's Sync is off (seen 11-05). |
| Clock into the unit | F8 | INVESTIGATE (Doc) | — | Needs CLOCK RECEIVE (was OFF). On OCTABAM1, USB and DIN clock together is broken (dual-clock bug). |
| Start / Continue / Stop into the unit | FA / FB / FC | INVESTIGATE (Doc) | — | Needs TRANSPORT RECEIVE (was OFF). With CLOCK RECEIVE on, the unit waits up to 16 s for clock. |
| Stop / start / restart by note | note 33 / 34 / 35 | INVESTIGATE (Doc) | — | Works without TRANSPORT RECEIVE. Note 34 toggles. |
| Song position | F2 | INVESTIGATE (Doc) | INVESTIGATE (Doc) | |
| Set tempo as a number | none | NO | NO | Only by sending clock at that rate. |
| Single-clock-source guard | — | SW | SW | **Required.** Octatrack.app sends its own clock *by default* (`octaClockOut` default true, 120 BPM). Live Sync plus the app clock gives two clocks. |

## 8. OT Recorder & Sampling

| Parameter / action | MIDI | Control | Feedback | Notes |
|---|---|---|---|---|
| Trigger recorder of active track: combo / INAB / INCD / SRC3 | note 60 / 61 / 62 / 63 | INVESTIGATE (Doc) | NO | One community report needed 60/64 in place of 61/62. Acts on the *active* track, which the Mac can't read. |
| Recorder arm | CC 53 | INVESTIGATE (Doc) | INVESTIGATE (Unk) | |
| Pickup play/stop, multiply, mute, cue | note 64 / 65 / 66 / 67 | INVESTIGATE (Doc) | NO | |
| Sequencer sync to pickup / sync + start | note 70 / 71 | INVESTIGATE (Doc) | NO | |
| Recording state (recording / done) | none | NO | NO | SW estimate only, from the trigger time and the recorder length in the snapshot. |
| Recorder setup (sources, RLEN, TRIG, loop) | none | NO | NO | |
| Retrieve recorded audio | none | NO | NO | Recorder buffers live in RAM. They reach the card only on save, and the card needs DISK MODE. |
| Capture OT audio in Live | USB audio ch 1–20 | SW | SW | Live audio tracks on the OctaBAM inputs. Enumeration was observed, but recording in Live is INVESTIGATE. |

## Hardware gate

These are run on the unit before any device code depends on them. They need **no new code**: use the app's REMOTE tab + MON
(`octa-midi-audit` build) and `ot_diag.py`. H1–H12 refer to `docs/OCTATRACK_MIDI_AUDIT.md` in the Monitor repo.

Unit settings first (PROJECT › MIDI). Write down the old values so they can be restored:
- TRIG CH T1–T8 = 1–8, on channels that no MIDI track uses.
- AUTO CH = 10.
- AUDIO CC IN = on.
- AUDIO CC OUT = INT+EXT.
- NOTE IN = STANDARD.
- NOTE OUT = INT+EXT.
- PROG CH SEND = on and PROG CH RECEIVE = on.
- During CC tests, CLOCK and TRANSPORT RECEIVE stay as they are.

| # | Test | Settles |
|---|---|---|
| G1 | Turn T1 SRC A on the unit, then watch MON | CC 16–45 feedback, and its channel (H2) |
| G2 | Move the physical crossfader | CC 48 TX channel (H3) |
| G3 | Send CC 48 = 0 / 127 | Which end is scene A (H4); whether it echoes |
| G4 | Press scene A + trig 1, then send CC 55 = 0 and 1 | Scene offset, both directions (H8) |
| G5 | Send CC 49/50/51 to T1; toggle mute on the MIXER page | Mute/solo/cue in both directions, plus echo (H5) |
| G6 | Send CC 46/47; turn LEVEL on the unit | Level / cue level TX |
| G7 | Change pattern on the unit (A and I banks); send CC 0 + PC | PC feedback, CC 0 send, remote select (H6, H7) |
| G8 | Send CC 61 = 0, stopped and while playing | Dump reply, count, order, channels |
| G9 | Send notes 24, 36, 72, 68/69, 33/34/35 | Note map, track move, transport by note |
| G10 | Send notes 60–64 on a Flex track with a recorder set up | Recorder/pickup triggering |
| G11 | Unplug/replug USB without a power cycle | Whether unit→Mac MIDI survives (H10) |
| G12 | App clock off; Live Sync on for the OT output; CLOCK + TRANSPORT RECEIVE on | Live as clock master over USB (H12) |
| G13 | Record OctaBAM ch 17/18 in Live for 60 s | USB audio streaming in a set |
| G14 | MIDI-track channel vs T1 = ch 1 | Collision from the ch 1 note 48 seen on 11-05 |
