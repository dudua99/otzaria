#!/bin/bash
# usage: run_probe.sh <tree> <log> <plugin 0|1> <cycles>
. /tmp/env.sh
export DISPLAY=:99 LANG=he_IL.UTF-8 LC_ALL=he_IL.UTF-8 LANGUAGE=he PROBE_PLUGIN=$3 CYCLES=$4
ulimit -c unlimited
cd "$1" && rm -rf build/linux/x64/profile/bundle/otzaria_data && touch build/linux/x64/profile/bundle/portable.marker
flutter drive --profile -d linux --use-application-binary build/linux/x64/profile/bundle/otzaria --driver test_driver/lindestroy_probe_test.dart -t test_driver/lindestroy_probe.dart > "$2" 2>&1
echo DRIVE-EXIT $? >> "$2"
