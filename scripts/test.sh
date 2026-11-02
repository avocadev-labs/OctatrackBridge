#!/bin/sh
# Rebuilds, then runs every check: node tests (model, core, panels), the sync script, the patcher structure.
set -e
ROOT="$(dirname "$0")/.."
sh "$ROOT/scripts/build.sh" >/dev/null
node --test "$ROOT"/tests/*.test.js 2>&1 | grep -E '^ℹ (pass|fail)|✖'
node "$ROOT/tests/otsync_test.js" | tail -1
python3 "$ROOT/tests/test_patcher.py" | tail -1
