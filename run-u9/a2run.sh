# 99-U9: tree = upstream/dev f5804bbf2 + merge PR #8205 (844c5bac1) + tool/perf_probe,integration_test from origin/perf/action-probe-btn + a2_test.dart
export PATH=/opt/flutter/bin:$PATH; source /opt/otzaria-probe-env.sh
cd /tmp/w/a2 && cp a2_test.dart integration_test/action_probe/a2_test.dart
bash tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/a2_test.dart --cpu ${CPU:-normal} --runs ${RUNS:-1} ${EXTRA:---count-builds} --out /tmp/w/pout/a2-${TAG:-normal}.tsv > /tmp/w/pout/log-a2-${TAG:-normal}.txt 2>&1
echo "a2 rc=$? $(date -u +%T)"
