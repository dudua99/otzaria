#!/bin/bash
. /opt/otzaria-probe-env.sh
export PATH=/root/flutter/bin:$PATH
for cpu in normal weak; do
 for i in 1 2 3; do
  for t in probe probe2; do
   cd /home/user/$t
   tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/readerb2_test.dart --cpu $cpu --runs 1 --count-builds --only 'links submenu,commentators submenu' --out /tmp/w/$t-$cpu.tsv > /tmp/w/$t-$cpu-$i.log 2>&1
   echo "$(date -u +%T) $t $cpu $i exit $?" >> /tmp/w/series.log
  done
 done
done
echo DONE >> /tmp/w/series.log
