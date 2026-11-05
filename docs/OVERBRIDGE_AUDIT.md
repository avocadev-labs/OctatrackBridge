# Overbridge-style Octatrack integration: audit and architecture (2026-11-05)

Phase 1 audit for the request "Octatrack Bridge — Overbridge-style integration". It builds on
[M4L_ECOSYSTEM_PLAN.md](M4L_ECOSYSTEM_PLAN.md) (engine + bus design) and [HARDWARE_CAPABILITIES.md](HARDWARE_CAPABILITIES.md)
(what the unit can do over MIDI); neither is repeated here. Each claim is marked **measured** (seen on this Mac today),
**code** (read in the source) or **inferred**.

## 1. What exists

| Piece | Where | Real capabilities (code) | Reuse |
|---|---|---|---|
| **Octatrack.app** ("Octatrack Audio Routing", tabs AUDIO · MIDI · SAMPLER · REMOTE) | Monitor repo, newest Octa code on `octa-midi-audit` | Reads the OT's USB audio (AVCaptureSession on the OctaBAM CoreAudio device, matched by UID; aggregates/virtual devices rejected, `OctaBAMDetector.swift:20`). 20-ch map `channelChoices` (`Monitor.swift:26-68`): stereo / L / R per fixed pair. Per-channel peaks (`AudioLane.inputPeaks`). Plays a downmix to the default output. MIDI: `OctaMIDIPorts` port choice, `OctaRemoteLink` (CC/PC/notes, sent vs confirmed, 250 ms echo guard), `MachineTransport` + `MIDIClockGenerator` (**clock out on by default, 120 BPM**). | Port choice, echo guard, CC/PC map, meters, map labels |
| **AVO ROUTE** | `~/github/AvocadoAudioRouter` | Opens the same HAL device by name (raw IOProc), C engine with drift-controlled resampler into the UCX II, its own map (`DeviceProfiles.swift` `stereoPairs`, splits only on odd left channels). Opens no MIDI. OSC to an M4L "Live Bridge" (47520/47521), audio claims notification `local.avoroute.audioClaims`. | Drift resampler, metering, claim notification |
| **Octatrack Bridge.amxd** | this repo | 317 automatable CC params, Push banks, PERF window, SYNC strip, connection lamp. Sends straight through its Live track. | Param model, connection rules, builder |
| **OT Crossfader.amxd** | this repo | XF + scene A/B, linked to the Bridge (`otb.link.*`). | Link pattern |
| Card tools | `ot_import.py`, `ot_scenes.py`, `ot_transfer.py` | Hashed card snapshots (scenes, parts), verified card writes. | Snapshot labels |

**Missing everywhere:** an audio path from the OT into Live, a shared channel map (each codebase has its own copy),
one MIDI owner, any IPC from Octatrack.app, latency measurement, and duplicate-monitoring control between apps.

## 2. What the 20 channels are

**They are real, independent USB audio streams**, not virtual buses or routing assignments:
- OCTABAM1 makes the unit a class-compliant USB device, "Elektron Octatrack DPS-1": 20 inputs, 44.1 kHz fixed, no
  outputs (**measured**, `system_profiler`, 2026-11-05).
- A 4 s capture of all 20 channels (**measured**, 2026-11-05, unit idle) gave a different floor per pair: T1 digital
  silence, T2/T4 −126 dB, T5–T7 −91 dB, MAIN −79 dB with L/R correlation 0.003. Each channel carries its own data.
- What a channel *contains* is the unit's routing, not ours (code + earlier measurement):
  - T1–T8 are **PRE taps**: post AMP/FX/scene locks, **pre** LEVEL, mute, crossfader and MAIN. A muted track is still
    heard on its tap.
  - A NEIGHBOR chain shows the same sound on several taps, delayed 63 samples per stage (measured 11-05). Summing
    T1+T2+T3 then plays it three times. Only the chain's last track should be monitored.
  - MAIN 17–18 already contains the tracks. Monitoring MAIN **and** tracks doubles them.
- So "8 independent audio streams" is true at the USB level, but they are 8 independent *sounds* only when the
  project's tracks are independent machines.

## 3. Getting the audio into Live (the blocker)

**Live cannot see any OT channel today** (**measured**, Live 12.4.25b1 log):
- Live's input device is the raw **Fireface UCX II** at 44.1 kHz. Live opens one input device, and the OT is a separate one.
- The existing aggregate **"UCX2 Live"** (Fireface + Deluge, 48 kHz) cannot take the OT, which only runs at 44.1 kHz.
- Neither Octatrack.app nor AVO ROUTE publishes audio to other apps.

Options, best first:

| | Path | Latency compensation | Cost / risk |
|---|---|---|---|
| **A (recommended now)** | New aggregate **"UCX II + Octatrack"**: UCX II clock main, OT drift-corrected, 44.1 kHz. OT = Live inputs 21–40 (OT Instrument **IN +** = 20). | Live's own, per External Instrument | One CoreAudio aggregate (reversible). The whole Live session runs at 44.1 kHz. Earlier sessions saw buffer jumps when mixing the OT with another device: drift correction must be on. |
| B | Live input device = Octatrack, output = UCX II | Live's own | No drift correction between the two clocks; Live's other inputs (UCX II) disappear. |
| C | AVO ROUTE → UCX II outputs → TotalMix loopback → Live inputs | Not compensated (the resampler ring is invisible to Live) | Extra latency; a second "hardware" in the path. Only as a monitoring fallback. |
| D (closest to real Overbridge) | Native AU/VST3 **OT Return** plug-in: reads the OT HAL device inside Live and resamples to Live's clock with AVO ROUTE's PI drift engine. It reports its latency to Live. | Plug-in latency reporting = full PDC, with no aggregate | Large build. The pieces exist: AvocadoRytm already builds the Monitor sources as a VST3, and AVO's C engine already resamples the OT. |

Elektron's Overbridge does not support the Octatrack at all: it streams over its own USB protocol into each plug-in
instance. Everything here goes through CoreAudio, so **D is the only path with per-instance audio and no aggregate**. A is what works now.

## 4. Instrument architecture in Live

| Container | MIDI to the OT | Audio from the OT | Latency comp. | Verdict |
|---|---|---|---|---|
| **Ableton External Instrument** | Yes (MIDI To + channel) | Yes (Audio From = any input of Live's device) | Yes (driver latency + Hardware Latency field) | **The base.** The only Live device that does all three. |
| M4L MIDI effect | Yes, through the track or a following External Instrument | No | — | Control layer: params, automation, routing selector, status |
| M4L Instrument | No (an instrument's output is audio; Max's direct port objects are not available in M4L; **inferred** from Max docs, not tested) | Only the track's own input | Only its own processing | Not suitable alone |
| Instrument Rack | Holds the chain; macros, presets (.adg) | — | — | Packaging: one preset per OT output |
| Native AU/VST3 | Possible (CoreMIDI in-process) | Possible (option D) | Yes | Long-term, see §3 D |

So each "OT Tn Instrument" is **an Instrument Rack: OT Instrument (M4L) → External Instrument**. Multiple instances
are fine. External Instrument keeps preset recall and its own latency field. **Not verified:** whether Live 12 lets Max
set External Instrument's Audio From (DeviceIO). OT Instrument tries this, and falls back to telling the user what to pick.

**Second blocker** (**measured**, Live log): Live's MIDI **output** "Elektron Octatrack DPS-1" has **Track = off**.
External Instrument's MIDI To lists only ports with Track on, so Settings › Link, Tempo & MIDI must turn it on. This
also means no Live track can have reached the OT over that port. The crossfader the user saw working on 11-05 must
have gone another way, for example DIN through DOREMiDi. That is unexplained.

## 5. MIDI ownership and the shared engine

Today up to **four writers** can reach the unit:
- the Bridge (through Live)
- External Instrument tracks
- Octatrack.app's REMOTE tab
- Octatrack.app's clock and transport (**on by default**)

Two clocks are possible whenever Live Sync is on as well.

Rules this design keeps:
1. **Notes from clips go through Live**: External Instrument, sample-accurate, compensated. They are never routed over a bus.
2. **CC/PC/clock have one owner**: the engine in Octatrack.app over the OSC bus (127.0.0.1:47510), as in the ecosystem
   plan, with an explicit `clockOwner`. Until that engine exists, the safe rule is **one writer per set**: either the
   Bridge or the OT Instruments' External Instruments send CCs, and Octatrack.app's clock is off while Live Sync drives the OT.
3. **No duplicate monitoring**: inside a Live set, OT Instruments claim channels on `otinst.claims`, and a clash is
   refused (§6). Across apps, AVO ROUTE already posts `local.avoroute.audioClaims`; the engine step should relay Live's
   claims there, so AVO mutes its OT strips while Live monitors them. **Not built.**

## 6. What this change builds (Phases 3 and 4, smallest verified piece)

- `shared/ot_audio_routing.json`: **the** 20-channel map (10 sources, odd-even pairs, stereo / mono L / mono R, PRE tap
  note). `device/js/audiorouting.js` reads it: channels per choice, `isValidPair`, Live input names with an aggregate
  offset, clash rule. Both apps' Swift maps (§1, read in this audit) agree with it (same pairs, same order).
  Pointing the Swift code at this file is a later step.
- **OT Instrument.amxd** (300 × 169):
  - SOURCE T1…CUE and OUTPUT STEREO / MONO L / MONO R. Only valid choices exist.
  - MIDI CH remap of all channel-voice bytes.
  - IN + offset.
  - Connection lamp: the Bridge's `connection.js` plus a `[midiinfo]` scan.
  - Set-wide claims: 2 s heartbeat, 5 s expiry. The older claim wins, the newer shows CLASH and does not route.
  - Best-effort External Instrument Audio From.
  - Settings are stored, not automatable, so automation can never re-route audio mid-song.
- Tests: 15 new node tests (map, pairs, clash, MIDI CH move, claims, expiry, routing set and refused) + patcher checks.
  `sh scripts/test.sh`: 59 node pass, otsync pass, patcher all pass.

**Not verified:** the device has not been opened in Live, no MIDI has been sent to the unit by this work, and no audio
has gone through Live. The routing write is speculative LOM and has its fallback.

## 7. Next steps (each needs the user or Live)

1. **Live settings:** Octatrack DPS-1 **output Track = on**. Choose path A by creating the "UCX II + Octatrack" aggregate
   (I can create it on request) and selecting it as Live's device at 44.1 kHz.
2. **Unit:** PROJECT › MIDI TRIG CH T1 = 1 (it was OFF on 10-24; AUTO = 10 works meanwhile with MIDI CH = 10).
3. **Live:** MIDI track → Instrument Rack: OT Instrument (T1, STEREO, IN + 20) → External Instrument (MIDI To OT, ch 1,
   Audio From 21/22). Play a clip.
   - Expected: the T1 trig plays, the audio returns on the track, and the status shows ✓ SET or the input to pick.
   - This also completes gate G13.
4. Measure the round trip: a click track recorded through the External Instrument gives the Hardware Latency value.
   Then save the rack as `OT T1.adg` and make T2–T8 / MAIN / CUE from it.
5. Then, in order: the engine bus (plan steps 1–3) → OT Track / Mixer / Scenes / Patterns / Transport / Recorder / FX
   as engine clients, each gated by its capability rows → option D if the aggregate proves unstable.
