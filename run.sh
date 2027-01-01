#!/bin/bash
# usage: run.sh <old|new> <mode>
V=$1; MODE=$2
source /work/env.sh
if [ $V = old ]; then F=/opt/f3.47.7; else F=/opt/f3.50.1; fi
ln -sfn /opt/wpe-$V/wpe-sdk /opt/wpe-sdk
export GIT_CONFIG_GLOBAL=/root/.gitconfig
export PATH=$F/flutter/bin:$PATH PUB_CACHE=/root/.pub-cache HOME=/work/home
export LANG=he_IL.UTF-8 LC_ALL=he_IL.UTF-8 LANGUAGE=he
mkdir -p /work/home/.config
cd /work/$V
rm -f /work/out/log-$MODE.txt
dbus-run-session -- xvfb-run -a -s "-screen 0 1600x1000x24" bash -c "openbox >/dev/null 2>&1 & flutter test integration_test/firstup_test.dart -d linux --dart-define=MODE=$MODE --dart-define=OUT=/work/out --timeout none" 2>&1 | tail -60
echo RUN-EXIT
