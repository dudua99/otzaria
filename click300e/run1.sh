#!/bin/bash
# run.sh <worktree> <tag> <cpu> <n>  — build if needed, then n real double clicks
wt=$1; tag=$2; cpu=$3; export XDO_N=$4
export PATH=/opt/flutter/bin:$PATH
source /opt/otzaria-probe-env.sh
rm -rf /tmp/xdo; mkdir -p /tmp/xdo
for n in $(seq 90 120); do [ -e "/tmp/.X11-unix/X$n" ] || break; done
Xvfb ":$n" -screen 0 1280x800x24 -nolisten tcp >/dev/null 2>&1 & xv=$!
export DISPLAY=":$n"; sleep 1
dbus-launch --exit-with-session openbox >/dev/null 2>&1 & sleep 1
bash /root/w/xdo/xdo1.sh & xs=$!
cd $wt
tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/click1_test.dart --cpu $cpu --data real --runs 1 --warm 0 --out /root/w/xdo/xdo-$tag.tsv > /root/w/xdo/xdo-$tag.log 2>&1
echo "EXIT $?" >> /root/w/xdo/xdo-$tag.log
cp /tmp/xdo/xdo.log /root/w/xdo/xdo-$tag.xdo.log 2>/dev/null
cp /tmp/xdo/events.log /root/w/xdo/xdo-$tag.events 2>/dev/null
grep -ah "click1 " /root/w/xdo/xdo-$tag.work/run-1/app.log > /root/w/xdo/xdo-$tag.results
kill $xs $xv 2>/dev/null
