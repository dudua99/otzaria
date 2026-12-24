export PATH=$HOME/sdk/flutter/bin:$PATH; source /opt/otzaria-probe-env.sh
O=/tmp/w/pout
while ! grep -q ALLDONE /tmp/w/logs/ab.log; do sleep 15; done
for i in 1 2 3 4; do
  if [ $((i%2)) = 1 ]; then order="pbr pbase"; else order="pbase pbr"; fi
  for t in $order; do
    (cd /tmp/w/$t && bash tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/tabs_test.dart --cpu normal --runs 1 --warm 10 --no-build --count-builds --only 'switch tab 3,switch tab 15' --out $O/w10-$t.tsv) >> $O/log-ab2-$t.txt 2>&1
    echo "w10 $t rc=$? $(date -u +%T)"
  done
done
echo AB2DONE
