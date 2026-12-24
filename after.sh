export PATH=$HOME/flutter/bin:$PATH
O=/root/scen/out
while ! grep -q ALLDONE /root/logs/measure.log; do sleep 20; done
for i in 1 2 3 4; do
  for t in base wt; do
    (cd /root/$t && bash tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/tabs_test.dart --cpu normal --runs 1 --count-builds --only 'switch tab 3' --out $O/$t-ab3.tsv) >> $O/log-$t.txt 2>&1
    echo "ab3 $t run $i done $(date -u +%T)"
  done
done
for t in base wt; do cp /root/scen/tabs3_test.dart /root/$t/integration_test/action_probe/tabs3_test.dart; done
for i in 1 2 3; do
  for t in base wt; do
    (cd /root/$t && bash tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/tabs3_test.dart --cpu normal --runs 1 --count-builds --out $O/$t-q3.tsv) >> $O/log-$t.txt 2>&1
    echo "q3 $t run $i done $(date -u +%T)"
  done
done
echo AFTERDONE
