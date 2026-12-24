# btn-tools1 99-U9: tree /tmp/w/a2 = upstream/dev 6bd20bed1 + tool/perf_probe,integration_test from origin/perf/action-probe-btn f1509e686 + probe-sumbuild.py (local frame-build log) + tools1_test.dart
export PATH=/opt/flutter/bin:$PATH; source /opt/otzaria-probe-env.sh
cd /tmp/w/a2 && cp /tmp/w/t1s/action_probe.dart.local integration_test/support/action_probe.dart && cp /tmp/w/t1s/tools1_test.dart integration_test/action_probe/tools1_test.dart
bash tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/tools1_test.dart --cpu ${CPU:-normal} --runs ${RUNS:-1} ${EXTRA:---count-builds} --out /tmp/w/pout/t1-${TAG:-normal}.tsv > /tmp/w/pout/log-t1-${TAG:-normal}.txt 2>&1
echo "t1 rc=$? $(date -u +%T)"
