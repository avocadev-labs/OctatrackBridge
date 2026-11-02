#!/bin/sh
# Generates both devices (device/*.amxd + the joined scripts) from device/js and the two builders.
set -e
cd "$(dirname "$0")/../device"
python3 build_bridge.py
python3 build_crossfader.py
