export PATH=/root/flutter/bin:$PATH
S=integration_test/action_probe/qa_search2_test.dart
while [ ! -f /root/ap/probe_done ]; do sleep 10; done
ONLY='first search פרוזבול,key 3 פרו,key 5 פרוזב,key 7 פרוזבול'
for n in 4 5; do for side in dev comb; do
  cd /root/$side && tool/perf_probe/run_action_probe.sh --scenario $S --cpu weak --runs 1 --warm 1 --no-build --only "$ONLY" --out /root/ap/weak_${side}_$n.tsv > /root/ap/weak_${side}_$n.log 2>&1
done; done
echo ALL-DONE > /root/ap/probe_done3
