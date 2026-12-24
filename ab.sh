export PATH=$HOME/sdk/flutter/bin:$PATH; source /opt/otzaria-probe-env.sh
O=/tmp/w/pout
run() { # $1 tree $2 cpu $3 only $4 out
  (cd /tmp/w/$1 && bash tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/tabs_test.dart --cpu $2 --runs 1 --no-build --count-builds --only "$3" --out $O/$4) >> $O/log-ab-$1.txt 2>&1
  echo "$2 $1 rc=$? $(date -u +%T)"
}
for i in 1 2 3 4 5 6; do
  if [ $((i%2)) = 1 ]; then order="pbase pbr"; else order="pbr pbase"; fi
  for t in $order; do run $t normal 'switch tab 3' ab3-$t.tsv; done
done
echo NORMALDONE
for i in 1 2 3 4; do
  if [ $((i%2)) = 1 ]; then order="pbase pbr"; else order="pbr pbase"; fi
  for t in $order; do run $t weak 'switch tab 3,switch tab 15' weak-$t.tsv; done
done
echo ALLDONE
