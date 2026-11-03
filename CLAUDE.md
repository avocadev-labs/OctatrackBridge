# CLAUDE.md — OctatrackBridge

Coding guidelines: @~/private-projects/claude-infra/global/guidelines/max-for-live.md, @~/private-projects/claude-infra/global/guidelines/hardware.md, @~/private-projects/claude-infra/global/guidelines/python.md

Two Max for Live MIDI effects for the Elektron Octatrack MKII (OCTABAM1 / OS 1.40C): **Octatrack Bridge** (the unit's face
as one jsui, 317 automatable CC params, SYNC strip, PERF window) and **OT Crossfader**. Plus Python CLI tools for card
snapshots. Stack: Max for Live (jsui, js), Python generators, Node tests.

Team rules (clean code, structure, token efficiency, git workflow) come from the global `CLAUDE.md`; this file only adds
what is specific to this project.

## Branches

`main` (d6fa86a) is the old v0.3 import (`otbridge.js`, `build_octatrack_bridge.py`) and lags far behind. Most advanced and
INSTALLED: `connection-status` (b2cf63b, NOT CONNECTED grey-out; worktree `.claude/worktrees/hardware-panel`). Also:
`worktree-hardware-panel` (67d10d0, v0.4 hardware face). All unmerged, no remote.

## Commands (quiet variants — always use these)

| Task | Command |
|---|---|
| Generate both devices | `sh scripts/build.sh` |
| All checks (build + node + patcher) | `sh scripts/test.sh 2>&1 \| tail -n 40` |
| Build + install both into Live | `sh scripts/install.sh` |
| Panel preview PNGs (build/) | `node scripts/render_preview.js` |

## Architecture (one line)

`device/build_bridge.py` and `build_crossfader.py` (with `maxpat.py`) join `otcore/otpanel/otsync/otperf/otxfpanel.js` into the patchers; core sends CC/PC per track, unit CCs set params without echo; the two devices link via `send otb.link.in` / `receive otb.link.out`.

## Where things live

```
device/   build_*.py, maxpat.py, ot*.js, *.amxd/*.maxpat (generated)
scripts/  build.sh, test.sh, install.sh, render_preview.js
tests/    *.test.js (node --test), otsync_test.js, test_patcher.py
ot_*.py   CLI tools (import, scenes, routing, monitor, transfer); *.otbridge.json = card snapshots
```

## Conventions specific to this project

- Edit the `build_*.py` generators and `device/ot*.js`; never the generated `.maxpat`/`.amxd`.
- The device never touches the CF card; scene data comes from snapshots imported beforehand.

## Workflow

- Plan/decisions: `docs/PLAN.md` and `docs/DECISIONS.md` once created by /plan-project.

## Gotchas

- Panels must be last in the patcher's `boxes` (sorted in the generators); Max draws the first box on top.
- Unfrozen .amxd: `ot*.js` must sit next to it. Delete the loaded device in Live and re-drag after installing. `install.sh` removes the stale `otbridge.js`.
- Set the Octatrack's OT TRIG CH T1-8, AUDIO CC OUT INT+EXT and PROG CH RECEIVE; MIDI To/From = Octatrack DPS-1. Scene value offset (0 = scene 1) is assumed.
- Installed but never tried in Live or on hardware.
