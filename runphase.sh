#!/bin/bash
# usage: runphase.sh <phase>
. /tmp/w/env.sh
export DISPLAY=:99
P=$1
cd /tmp/w/app
rm -rf /tmp/shots_$P /tmp/w/out_$P; mkdir -p /tmp/shots_$P /tmp/w/out_$P
flutter build linux --debug -t integration_test/shots_7883_main.dart --dart-define=SHOTS_DIR=/tmp/shots_$P --dart-define=PHASE=$P --dart-define=ARCHIVE=/tmp/w/design-gallery.otzplugin --dart-define=OUT_DIR=/tmp/w/out_$P > /tmp/w/build_$P.log 2>&1 || { echo BUILD_FAIL; exit 1; }
timeout 900 build/linux/x64/debug/bundle/otzaria > /tmp/w/app_$P.log 2>&1
echo "EXIT $?"
