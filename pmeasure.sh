export PATH=$HOME/sdk/flutter/bin:$PATH
O=/tmp/w/pout
for t in pbase pbr; do (cd /tmp/w/$t && flutter pub get >/dev/null 2>&1 && bash tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/tabs_test.dart --cpu normal --runs 1 --only 'switch tab 3' --out $O/warmup-$t.tsv) >> $O/log-$t.txt 2>&1; echo "built $t $(date -u +%T)"; done
while [ "$(wc -l < /tmp/w/related-done.txt 2>/dev/null)" != 2 ]; do sleep 20; done
ONLY='switch tab 3,switch tab 15,switch tab 40,close tab 15'
for i in 1 2 3 4 5; do
  for t in pbase pbr; do
    (cd /tmp/w/$t && bash tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/tabs_test.dart --cpu normal --runs 1 --count-builds --only "$ONLY" --out $O/$t-normal.tsv) >> $O/log-$t.txt 2>&1
    echo "normal $t run $i done $(date -u +%T)"
  done
done
for i in 1 2 3; do
  for t in pbase pbr; do
    (cd /tmp/w/$t && bash tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/tabs_test.dart --cpu weak --runs 1 --count-builds --only 'switch tab 3,switch tab 15' --out $O/$t-weak.tsv) >> $O/log-$t.txt 2>&1
    echo "weak $t run $i done $(date -u +%T)"
  done
done
echo ALLDONE
