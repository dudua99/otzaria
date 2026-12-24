source /opt/otzaria-probe-env.sh; export PATH=/opt/fl/flutter/bin:$PATH
cd /tmp/w/probedev
bash tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/tools2_test.dart --cpu weak --runs 3 --warm 2 --no-build --out /tmp/t2/dev-weak.tsv > /tmp/t2/run2.log 2>&1
echo "exit $?" >> /tmp/t2/run2.log
