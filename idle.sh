export PATH=$HOME/sdk/flutter/bin:$PATH; source /opt/otzaria-probe-env.sh
O=/tmp/w/pout
for i in 1 2 3; do
  if [ $((i%2)) = 1 ]; then order="pbase pbr"; else order="pbr pbase"; fi
  for t in $order; do
    (cd /tmp/w/$t && bash tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/tabs_test.dart --cpu normal --runs 1 --warm 3 --idle 30 --no-build --only 'switch tab 3' --out $O/idle-$t.tsv) >> $O/log-idle-$t.txt 2>&1
    echo "idle $t rc=$? $(date -u +%T)"
  done
done
echo IDLEDONE
