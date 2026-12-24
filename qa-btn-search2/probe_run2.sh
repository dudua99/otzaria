# continuation of probe_run.sh: dev_1 was running when the driver was replaced.
export PATH=/root/flutter/bin:$PATH
S=integration_test/action_probe/qa_search2_test.dart
while pgrep -f "run_action_probe.sh" >/dev/null; do sleep 10; done
for spec in comb_1 dev_2 comb_2 dev_3 comb_3; do side=${spec%_*}; n=${spec#*_}
  cd /root/$side && taskset -c 0,1 tool/perf_probe/run_action_probe.sh --scenario $S --cpu normal --runs 1 --warm 2 --no-build --out /root/ap/normal_${side}_$n.tsv > /root/ap/normal_${side}_$n.log 2>&1
done
ONLY='first search פרוזבול,key 3 פרו,key 5 פרוזב,key 7 פרוזבול'
for n in 1 2 3; do for side in dev comb; do
  cd /root/$side && tool/perf_probe/run_action_probe.sh --scenario $S --cpu weak --runs 1 --warm 1 --no-build --only "$ONLY" --out /root/ap/weak_${side}_$n.tsv > /root/ap/weak_${side}_$n.log 2>&1
done; done
echo ALL-DONE > /root/ap/probe_done
