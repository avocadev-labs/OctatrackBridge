# Octatrack M4L ecosystem: architecture and implementation plan

Status: **plan only.** No device or engine code has been changed. Capabilities are in
[HARDWARE_CAPABILITIES.md](HARDWARE_CAPABILITIES.md). This plan builds nothing on a row that is still INVESTIGATE.

## 1. What exists today

| Piece | Where | Owns |
|---|---|---|
| **Octatrack.app** (USB Instrument Monitor) | `~/Documents/ChatGPT/SNAPS חלונות/Deluge USB Monitor`, branch `octa-midi-audit` | Port choice (`OctaMIDIPorts`: AUTO/picked/Offline), the REMOTE tab, `OctaRemoteState` (sent vs confirmed, 250 ms echo guard), `MachineTransport` (FA/FB/FC), `MIDIClockGenerator` (**clock on by default, 120 BPM**), the SAMPLER (slice chain → card), and the AUDIO tab (OctaBAM 20 ch). |
| **Octatrack Bridge.amxd** | this repo, `device/` | Sends MIDI directly through its Live track: 317 automatable params, Push banks, PERF window, SYNC strip, PLAY/REC notes. Its echo guard is `fromHw`/`heard`. |
| **OT Crossfader.amxd** | this repo | Crossfader and scenes. Talks to the Bridge through `otb.link.in/out` (one pair per set). |
| Card tools | `ot_import.py`, `ot_scenes.py`, `ot_transfer.py` | Hashed snapshots (scenes, parts, slots, [STATES]) and verified writes to the card. |

The gaps that shape this plan:
- **The app has no IPC.** It has no OSC, socket, XPC or virtual MIDI port. Its only inbound path is the `local.monitor.togglePanel` notification.
- **Today there are two independent MIDI writers** to the same unit: the Bridge (through Live) and the app (CoreMIDI). If both run, messages are duplicated and two clocks compete.
- The two codebases cover different MIDI. The app lacks CC 47/50/51, CC 112–127 and notes 33–35/60–71. The Bridge lacks clock and the app's port picker.
- The Bridge passes `midiin` straight through to `midiout`. If Monitor = In, the unit's CCs could loop back to it (unverified).
- The same Swift sources are compiled into AVO ROUTE (`avo-host`) and the AvocadoRytm plug-in, so a server must not start in those hosts.

## 2. Target architecture

```
 Live set                                         Octatrack.app (unchanged UI, new engine core)
 ┌──────────────┐  OSC/UDP 127.0.0.1             ┌──────────────────────────────────────────┐
 │ OT Track Ctl │──┐                             │ OctaEngine                               │
 │ OT XF/Scenes │──┼──► /ot/set, /ot/sub ──────► │  state store (value, sent|confirmed|?)   │   CoreMIDI
 │ OT Mixer …   │──┘                             │  key→MIDI map (channels = 1 source)      │──► "Elektron
 │ (any subset) │ ◄── /ot/state, /ot/unit ◄───── │  dedupe + coalesce + echo guard          │◄── Octatrack
 └──────────────┘                                │  clock/transport owner (one source)      │    DPS-1"
       ▲ Live params (automation, Push)          │  REMOTE tab = just another client        │
       │                                         └──────────────────────────────────────────┘
 MIDI track → OT  (timing-critical notes from clips only, never CCs)
```

**Rules:**
1. **One writer per message class.** The engine is the only sender of CC, PC, control notes, clock and transport to
   the unit. Live tracks may still send *clip notes* (24–31/36–43/72–96) directly, because timing matters there. They
   never send CCs, and Live's Sync to the OT port is used **only** if the engine's clock is off (rule 6).
2. **Devices speak semantic keys, not MIDI**, for example `t3.amp.c`, `t3.mute`, `xf`, `scene.a`, `pattern`. Channel
   settings (TRIG CH, AUTO, PROG CH, scene offset) live only in the engine, which reuses the existing `octaRemote*`
   UserDefaults. The Bridge's FIRST/AUTO/PC settings migrate into it.
3. **Dedupe in the engine:**
   - It sends a key only when the value differs from the last value sent or confirmed.
   - Bursts are coalesced per key, keeping the latest value (≤ 1 msg per key per 5 ms, global cap ~1000 msg/s).
   - A value echoed by the unit within the echo window is absorbed.
   - When two devices own the same key, the last writer wins. The engine then broadcasts `/ot/state` to every subscriber.
4. **Devices never re-emit received state.** Incoming `/ot/state` updates the Live param with a *from-engine* flag that
   suppresses sending; this is the existing `fromHw` pattern. Moves on the unit then land in Live's arrangement record.
5. **Every state value has a status:**
   - `confirmed`: the unit reported it.
   - `sent`: we sent it but the unit has not confirmed it.
   - `unknown`: there is no data.
   - `snapshot`: it comes from a card file, with the file's age.
   
   Devices draw these differently (solid / hollow / grey / dotted). This extends `OctaRemoteState.confirmed`.
6. **Single clock source.** The engine has one `clockOwner` setting with three values: `engine`, `live` or `unit`.
   - With `live`, the engine stops its clock and transport and shows "Live is master".
   - With `unit`, nothing is sent to the unit's clock or transport input.
   
   The Transport device sets this setting; it is never left implicit. The app's current *default-on* clock must become
   `engine`-only by explicit choice. (This default is a likely cause of "OT doesn't play in sync" when Live Sync is on too.)
7. **Server only in Octatrack.app:** `MonitorHost.isPlugin == false` and the octa bundle. AVO ROUTE and the plug-ins
   never open the port or the server.

### Bus protocol (draft, versioned `v1`)
Localhost UDP OSC. The server binds `127.0.0.1` only; it never binds all interfaces.

| Address | Direction | Args |
|---|---|---|
| `/ot/hello` | device → engine | `id`, `replyPort`, `protocol` |
| `/ot/bye` | device → engine | `id` |
| `/ot/sub` | device → engine | `id`, key patterns (`t*.mute`, `xf`, …) |
| `/ot/set` | device → engine | `id`, `key`, `value` |
| `/ot/act` | device → engine | `id`, `action` (`arm.track`, `note.trig`, `dump`, `trk.next` …) |
| `/ot/state` | engine → device | `key`, `value`, `status`, `ageMs` |
| `/ot/unit` | engine → device | `connected`, `port`, `clockBpm`, `playing`, `clockOwner` |
| `/ot/ping` | both | 1 s heartbeat. A device greys itself after 3 s without one (the existing offline veil). |

The engine listens on fixed port **47510**. 47500 is taken by the AvocadoLoader Remote Script, so don't reuse it.
Each device needs its own reply port, because a UDP port binds once.
- Preferred: `node.script` with `dgram.bind(0)`, which picks a free port, then reports that port in `hello`.
- Fallback: `[udpreceive]` on a port from 47520–47599, retried on failure.

Spike S1 decides between them.

### Track modes (every per-track device)
- **Fixed:** a stored `Target` param, T1–T8.
- **Follow:** follows the engine's shared `sel` key. Any client can set `sel`: the app's REMOTE tab, the Bridge face, or
  another device.
- An optional **follow-unit** source sets `sel` from the channel of an incoming knob-turn CC. This only works after a
  knob moves, so it stays INVESTIGATE (Unk) until G1 shows it is reliable.

The OT's active track can't be read, so actions that act on the unit's *active* track carry a warning in the UI and in
the docs: TRK± (notes 68/69), recorder notes 60–71 and AUTO-channel CCs.

### Device conventions
- **Compact Device View:** 169 px high, 300–540 px wide, showing the main controls plus a status lamp.
- **Expanded editor:** a floating window, using the PERF pattern (`thispatcher` + `pcontrol`, reopened on load).
- **Live params** only for continuous or performative values, with Push banks. Settings are hidden stored params.
- **No transmit for 800 ms after load** (the existing `ARM_MS`), so recalling a set sends nothing.
- The shared JS goes in `device/js/client/`: bus client, param binding, track mode, status drawing and the offline veil.
  `device/maxpat.py` stays the only builder.

### What is preserved
- **Octatrack Bridge.amxd** and **OT Crossfader.amxd** stay installed and unchanged, and keep their direct-MIDI path.
  - A later `ENGINE` option lets the Bridge route through the bus.
  - In `DIRECT` mode the Bridge shows a warning when the engine reports another writer.
- The app's REMOTE tab keeps its UI. Internally it becomes an engine client, so it never sends to the unit itself.
- All UserDefaults keys, CLI tools and card snapshots are kept.

## 3. Feasible scope per device (from the matrix)

| Device | Buildable now with the engine | Blocked on the gate | Never (over MIDI) |
|---|---|---|---|
| 1 Track Control | Target/follow, sent-state UI, crossfader-independent controls (CC sends) | Every feedback path, CC 61 dump, mute/solo/cue echo | Machine/slot names (snapshot only) |
| 6 Crossfader & Scenes | XF send (HW-CTRL ✓), morph preview from snapshot | Scene offset, XF end, XF/scene feedback | Live morphed values, scene editing |
| 5 Mixer | Level/cue/mute/solo/cue sends, MIDI-track mutes | Feedback, meters (G13) | MAIN/CUE master, MIX page |
| 7 Transport & Sync | BPM and play state *from* the unit (HW-FB ✓), clock-owner switch | Clock/transport *into* the unit (G12) | Numeric tempo |
| 4 Pattern & Bank | Snapshot pattern display | PC/CC 0 both ways (G7) | Part select, length |
| 3 Sound Designer | Page-1 sends, snapshot-based labels | Feedback (G1) | FX type, FX page 2, LFO setup |
| 2 Sample Editor | Offline waveform/markers/slice tools (SW) | SRC CCs (G1), note maps | Sample load, live waveform |
| 8 Recorder & Sampling | Live-side capture of OctaBAM audio (after G13) | Recorder notes (G10) | Record state, audio retrieval over MIDI |

## 4. Implementation plan

Each step is one PR of ~150–400 lines, with tests. Nothing ships to `/Applications` without a version bump and a rollback copy.

| Step | Repo | Work | Exit check |
|---|---|---|---|
| **0 Hardware gate** | — | Run G1–G14 (no code) and update the matrix with dates. | Matrix has no INVESTIGATE rows for the Track/XF/Mixer devices, or each remaining one is explicitly accepted as send-only. |
| 1 Engine extract | Monitor | Extract `OctaEngine` (state store, key→MIDI map, dedupe/coalesce, echo guard) from `OctaRemoteLink`/`OctaRemoteModel`. The REMOTE tab calls it. No behaviour change. | `--self-test` and `--octa-loopback-test` pass; REMOTE tab renders as before. |
| 2 Missing messages | Monitor | Add CC 47/50/51/52–54/57/58, CC 112–127 and notes 33–35/60–71 to the key map, plus a `clockOwner` setting (explicit, migrates the current default). | Loopback test covers each message once, with no duplicates. |
| 3 Bus server | Monitor | OSC v1 on 127.0.0.1:47510, Octatrack.app only, plus `docs/OT_BUS.md`. | Loopback test: two fake clients, last writer wins, one MIDI message per change. |
| S1 spike | this repo | `node.script` + `dgram` inside an M4L device in Live 12: bind(0), round-trip latency, behaviour when the device is duplicated. | Numbers written into this plan, and transport choice fixed. |
| 4 Client library | this repo | `device/js/client/*` (bus, binding, track mode, status, offline), node tests with stubs. | `sh scripts/test.sh` green. |
| **5 OT Track Control** | this repo | First prototype: target/follow, mute/solo/cue, level/cue level, trig/sample notes, arm keys, status lamps, expanded editor with the 5 pages. | Tests pass; in Live, two instances (fixed T1, follow) produce exactly one MIDI message per change on the app's MON. |
| **6 OT Crossfader & Scenes** | this repo | A new device. The old OT Crossfader stays. XF + A/B, snapshot morph preview, lock dots. | Same single-message check; scene-A end matches G3. |
| **7 OT Mixer** | this repo | 8 strips: level/cue/M/S/C and MIDI-track M/S; meters only if G13 passes. | Same. |
| 8+ | both | Transport & Sync, Pattern & Bank, Sound Designer, Sample Editor, Recorder, in that order, each gated by its rows. | — |

## 5. Open decisions

1. **Which "macOS application" is the engine.** This plan assumes **Octatrack.app**: it already owns the port, state,
   clock and REMOTE tab. Octatrack Bridge itself is an M4L device, not a macOS app.
2. **The bus requires the app to be running.** Independence here means each device works without the *other* devices.
   With no engine, the devices grey out; they never fall back to direct MIDI, which would break the one-writer rule.
3. **Clip notes stay on a Live MIDI track** (rule 1), not routed over the bus, because the bus adds jitter.
