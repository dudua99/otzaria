#!/bin/bash
MODE=$1
. /tmp/w/env.sh
export LANG=he_IL.UTF-8 LC_ALL=he_IL.UTF-8 LANGUAGE=he
mkdir -p /tmp/w/out; cd /home/user/p89
rm -f /tmp/w/out/log-$MODE.txt
dbus-run-session -- xvfb-run -a -s "-screen 0 1600x1000x24" bash -c "openbox >/dev/null 2>&1 & flutter test integration_test/s89_test.dart -d linux --dart-define=MODE=$MODE --dart-define=OUT=/tmp/w/out --dart-define=MIRROR=/tmp/mirror --timeout none" > /tmp/w/out/run-$MODE.txt 2>&1
echo RUN-EXIT=$? >> /tmp/w/out/run-$MODE.txt
