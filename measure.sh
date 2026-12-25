#!/bin/bash
# btn-tools1b: base vs branch, 'calendar select day' + 'calendar next month', 5 launches, normal + weak
export PATH=/root/flutter/bin:$PATH; source /opt/otzaria-probe-env.sh
cd /root/w/m
ONLY='calendar select day,calendar next month'
S=integration_test/action_probe/tools1_test.dart
run() { # tag cpu extra...
  local tag=$1 cpu=$2; shift 2
  bash tool/perf_probe/run_action_probe.sh --scenario $S --cpu $cpu --runs 5 --count-builds --only "$ONLY" "$@" --out /root/w/out/$tag.tsv > /root/w/out/log-$tag.txt 2>&1
  echo "$tag rc=$? $(date -u +%T)" >> /root/w/out/status.txt
  bash /root/w/pushout.sh "$tag"
}
git -C /root/w/m checkout -q upstream/dev -- lib
run base-normal normal
run base-weak weak --no-build
git -C /root/w/m checkout -q 815bf8b2b88d400bf2f7185d8a9e6e0d39994358 -- lib/tools/calendar/widgets/calendar_top_bar.dart
run branch-normal normal
run branch-weak weak --no-build
echo ALL-DONE >> /root/w/out/status.txt
