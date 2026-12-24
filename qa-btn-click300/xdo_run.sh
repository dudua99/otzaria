#!/bin/bash
# xdo_run.sh <side> <cpu>  — 50 real double clicks via xdotool on the xdo300 binary
side=$1; cpu=$2
export PATH=/opt/fl/flutter/bin:$PATH
source /opt/otzaria-probe-env.sh
rm -rf /tmp/xdo; mkdir -p /tmp/xdo
for n in $(seq 90 120); do [ -e "/tmp/.X11-unix/X$n" ] || break; done
Xvfb ":$n" -screen 0 1280x800x24 -nolisten tcp >/dev/null 2>&1 & xv=$!
export DISPLAY=":$n"; sleep 1
dbus-launch --exit-with-session openbox >/dev/null 2>&1 & sleep 1
/home/user/w/xdo300.sh & xs=$!
cd /home/user/w/$side
tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/xdo300_test.dart --cpu $cpu --runs 1 --warm 0 --no-build --out /home/user/w/res/xdo-$side-$cpu.tsv > /home/user/w/res/xdo-$side-$cpu.log 2>&1
echo "EXIT $?" >> /home/user/w/res/xdo-$side-$cpu.log
cp /tmp/xdo/xdo.log /home/user/w/res/xdo-$side-$cpu.xdo.log
grep -h 'xdo ' /home/user/w/res/xdo-$side-$cpu.work/run-1/app.log > /home/user/w/res/xdo-$side-$cpu.results
kill $xs $xv 2>/dev/null
