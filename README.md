# Octatrack Bridge (Max for Live)

Two Max for Live **MIDI Effects** for the Elektron Octatrack MKII (OCTABAM1 / OS 1.40C):

- **Octatrack Bridge** (1500 px, or 900 px COMPACT): the unit's face in Live, with all 317 controllable CC values as
  automatable Live parameters, trig keys, SYNC strip and a floating PERF window.
- **OT Crossfader** (540 px): a big crossfader and scene A/B pickers; it drives the Bridge.

**Status:** work in progress. The v0.4 code is on branch `connection-status`; this `main` still holds the older v0.3
import. Installed to Live's User Library, not yet tried in Live or on hardware.

## Build and install (on `connection-status`)

    sh scripts/test.sh       # builds, runs node and patcher checks
    sh scripts/install.sh    # copies into User Library/Presets/MIDI Effects/Max MIDI Effect/Octatrack Bridge

Delete a loaded device in Live and drag it in again after installing.

## Requirements

- macOS, Ableton Live with Max for Live, Python 3, Node.
- Octatrack MKII over USB (port "Elektron Octatrack DPS-1"); set TRIG CH T1-8, AUDIO CC OUT INT+EXT, PROG CH RECEIVE.
- Normal playing mode only: the device never uses USB disk mode or the CF card.

The older v0.3 notes on this branch describe the mode rule and snapshot import; see the branch README for v0.4 details.
