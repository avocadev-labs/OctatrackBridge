# Octatrack Bridge

A Max for Live MIDI Effect for the Elektron Octatrack MKII (OS 1.40C): crossfader and scene A/B control over MIDI, a calculated scene-morph preview, a MIDI monitor and a SYNC zone (tempo, transport, RESYNC).
Python CLIs alongside it import project snapshots from the CF card (USB DISK MODE), parse bank files, and diagnose MIDI and routing.

## Commands

| Task | Command | Notes |
|---|---|---|
| Test (all three pass) | `node tests/otbridge_test.js && node tests/autoload_test.js && node tests/otsync_test.js` | Max globals are shimmed; no Max or hardware needed |
| Build **and install** | `python3 build_octatrack_bridge.py` | Regenerates `Octatrack Bridge.maxpat` / `.amxd`, copies the device + JS into Live's User Library and **deletes** the old `OT Bridge` folder there |
| Snapshot status | `python3 ot_import.py status` | Works any time; `list` / `snap` / `verify` need USB DISK MODE |
| Parse a project | `python3 ot_scenes.py "<project dir>" [out.json]` | Read-only |
| Card transfer | `python3 ot_transfer.py status` / `send FILE --to DIR` | Verifies every file by size + SHA-256 |
| MIDI tools | `python3 ot_monitor.py`, `python3 ot_diag.py ports` | Need `mido` + `python-rtmidi` (not installed in system python3; the venv path in the README no longer exists) |

No package manager, linter, formatter or CI is set up.

## Structure

- `otbridge.js`: device core (MIDI out, echo suppression, arming, snapshot load, morph preview). Max 9 `js`, **ES5 only**.
- `otsync.js`: SYNC zone (Live tempo, Start/Stop/Continue, RESYNC on the next bar). ES5 only.
- `build_octatrack_bridge.py`: generates the patcher in code; never hand-edit `.maxpat` / `.amxd`.
- `ot_import.py`: snapshot import to `~/Music/Music Production/Hardware/Octatrack Bridge/snapshots/`, writes `current.otbridge.json`.
- `ot_scenes.py`: bank-file parser (offsets from octabam firmware docs).
- `ot_routing.py` + `ot_monitor.py`: routing model and live monitor; `routing.live.json` is its export.
- `ot_diag.py`, `ot_transfer.py`: diagnostics and safe card transfer.
- `tests/`: plain node scripts that `require` the JS files and print `ok` / `FAIL`.
- `*.otbridge.json`: captured snapshot data. `LAYOUT_v0.3.md`: UI layout spec. `diag_log_*.txt`: evidence log.

## Conventions

- The device runs in normal playing mode only and never touches the CF card; scene data comes from snapshots.
- Nothing is transmitted on load or preset restore; devices arm 800 ms after load. Keep tests asserting this.
- Hardware-reported, local and calculated values stay labelled separately (HW / LOCAL / Preview); never invent values the firmware cannot report.
- JS files export via `if (typeof module !== "undefined") module.exports = {...}` so node tests can load them.
- Each JS/Python file opens with a header comment: purpose, inlets/outlets or CLI usage, and the facts it relies on.
- Python: stdlib only except the MIDI tools; CLIs use `sys.argv` or `argparse`; card access is read-only except `ot_transfer.py send`.
- Tunables are module-level constants at the top of each file (e.g. `ARM_MS`, `FONT_BUMP`, `STALE_HOURS`).
- Paths are hard-coded to this Mac (`SNAP_DIR` in `otbridge.js`, User Library path in the build script).

## Known stale docs

`README.md` describes v0.2 (`OT Bridge`, `build_otbridge.py`); the device is now `Octatrack Bridge` v0.3 built by `build_octatrack_bridge.py`.
