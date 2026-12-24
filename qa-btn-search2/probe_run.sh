# qa-btn-search2: dev 6e4af49ce vs comb e637352af, alternating. Binaries prebuilt (--no-build).
export PATH=/root/flutter/bin:$PATH
S=integration_test/action_probe/qa_search2_test.dart
for n in 1 2 3; do for side in dev comb; do
  cd /root/$side && taskset -c 0,1 tool/perf_probe/run_action_probe.sh --scenario $S --cpu normal --runs 1 --warm 2 --no-build --out /root/ap/normal_${side}_$n.tsv > /root/ap/normal_${side}_$n.log 2>&1
done; done
for n in 1 2 3; do for side in dev comb; do
  cd /root/$side && tool/perf_probe/run_action_probe.sh --scenario $S --cpu weak --runs 1 --warm 1 --no-build --out /root/ap/weak_${side}_$n.tsv > /root/ap/weak_${side}_$n.log 2>&1
done; done
echo ALL-DONE > /root/ap/probe_done
