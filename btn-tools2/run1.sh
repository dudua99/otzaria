source /opt/otzaria-probe-env.sh; export PATH=/opt/fl/flutter/bin:$PATH
cd /tmp/w/probedev && flutter pub get > /tmp/t2/pub.log 2>&1
bash tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/tools2_test.dart --cpu normal --runs 1 --warm 2 --count-builds --out /tmp/t2/dev-normal.tsv > /tmp/t2/run1.log 2>&1
echo "exit $?" >> /tmp/t2/run1.log
