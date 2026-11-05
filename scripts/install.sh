#!/bin/sh
# Builds and installs the three devices into Live's User Library (one folder, every .amxd + their scripts).
set -e
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
DEST="$HOME/Music/Music Production/Samples/User Library/Presets/MIDI Effects/Max MIDI Effect/Octatrack Bridge"
sh "$ROOT/scripts/build.sh" >/dev/null
mkdir -p "$DEST"
cd "$ROOT/device"
cp "Octatrack Bridge.amxd" "OT Crossfader.amxd" "OT Instrument.amxd" otinstrument.js otpanel.js otcore.js otxfpanel.js otperf.js otsync.js "$DEST/"
rm -f "$DEST/otbridge.js"          # v0.3's core, replaced by otcore.js
echo "installed -> $DEST"
