#!/bin/bash
# usage: run.sh <old|new> <mode> [tag]
V=$1; MODE=$2; TAG=${3:-$2}
source /work/env.sh
W=/opt/wpe-$V/wpe-sdk
export WPE_SDK=$W PKG_CONFIG_PATH=$W/lib/pkgconfig LD_LIBRARY_PATH=$W/lib LIBRARY_PATH=$W/lib
if [ $V = old ]; then F=/opt/f3.47.7; else F=/opt/f3.50.4; fi
export GIT_CONFIG_GLOBAL=/root/.gitconfig
export PATH=$F/flutter/bin:$PATH HOME="/work/בית"
export LANG=he_IL.UTF-8 LC_ALL=he_IL.UTF-8 LANGUAGE=he
cd /work/$V
rm -f /work/out/log-$TAG.txt
dbus-run-session -- xvfb-run -a -s "-screen 0 1600x1000x24" bash -c "openbox >/dev/null 2>&1 & flutter test integration_test/fu2_test.dart -d linux --dart-define=MODE=$MODE --dart-define=TAG=$TAG --dart-define=OUT=/work/out --timeout none" > /work/out/run-$TAG.txt 2>&1
echo RUN-EXIT $? >> /work/out/run-$TAG.txt
