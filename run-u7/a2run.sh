export PATH=$HOME/sdk/flutter/bin:$PATH; source /opt/otzaria-probe-env.sh
cd /tmp/w/a2 && flutter pub get >/dev/null 2>&1 && python3 tool/ci/prepare_native_build_dependencies.py --platform linux --arch x64 --mode profile > /tmp/w/pout/native-a2.log 2>&1
bash tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/a2_test.dart --cpu normal --runs 1 --count-builds --out /tmp/w/pout/a2-normal.tsv > /tmp/w/pout/log-a2.txt 2>&1
echo "a2 rc=$? $(date -u +%T)"
