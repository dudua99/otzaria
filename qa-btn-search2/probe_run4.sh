export PATH=/root/flutter/bin:$PATH
S=integration_test/action_probe/qa_search2_test.dart
while [ ! -f /root/ap/probe_done3 ]; do sleep 5; done
for n in 1 2 3; do for side in dev comb; do
  cd /root/$side && tool/perf_probe/run_action_probe.sh --scenario $S --cpu weak --runs 1 --warm 3 --no-build --only "key 3 פרו" --out /root/ap/k3weak_${side}_$n.tsv > /root/ap/k3weak_${side}_$n.log 2>&1
done; done
echo ALL-DONE > /root/ap/probe_done4
