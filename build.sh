export PATH=$HOME/sdk/flutter/bin:$PATH; source /opt/otzaria-probe-env.sh
O=/tmp/w/pout
for t in pbase pbr; do
  cd /tmp/w/$t && flutter pub get >/dev/null 2>&1 && python3 tool/ci/prepare_native_build_dependencies.py --platform linux --arch x64 --mode profile > $O/native-$t.log 2>&1
  bash tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/tabs_test.dart --cpu normal --runs 1 --only 'switch tab 3' --out $O/warmup-$t.tsv > $O/log-$t.txt 2>&1
  echo "built $t $(date -u +%T) rc=$?"
done
echo BUILDDONE
