#!/bin/bash
# usage: run.sh <bundle> <outprefix> [weak]  env PAN_PDF, PAN_WHICH, PAN_ROUNDS
set -u
B=$1; O=$2; W=${3:-}
. /opt/otzaria-probe-env.sh
export LANG=he_IL.UTF-8 LC_ALL=he_IL.UTF-8
D=$(mktemp -d /home/user/m/data.XXXX)
export PERF_DATA_DIR=$D/fx
pre=""
if [ "$W" = weak ]; then pre="taskset -c 0"; fi
python3 /home/user/m/cpuprof2.py $O.log $O.prof &
PP=$!
timeout 600 xvfb-run -a -s "-screen 0 1280x800x24" dbus-run-session -- $pre $B/otzaria > $O.log 2>&1
echo "exit $?" >> $O.log
sleep 1; kill $PP 2>/dev/null
rm -rf $D
grep -E "^PANPROBE " $O.log | sed 's/^PANPROBE //' > $O.jsonl
