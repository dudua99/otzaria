#!/bin/bash
# interleaved dev (/home/user/probe) / branch (/home/user/probe2), 4 launches a side per cpu
. /opt/otzaria-probe-env.sh
export PATH=$HOME/sdk/flutter/bin:$PATH
for cpu in normal weak; do
 for i in 1 2 3 4; do
  for t in probe probe2; do
   cd /home/user/$t
   tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/readerb2_test.dart --cpu $cpu --runs 1 --count-builds --no-build --only 'links submenu,commentators submenu' --out /home/user/w/res/$t-$cpu.tsv > /home/user/w/res/$t-$cpu-$i.log 2>&1
   echo "$(date -u +%T) $t $cpu $i exit $?" >> /home/user/w/res/series.log
  done
 done
done
echo DONE >> /home/user/w/res/series.log
