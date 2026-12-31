unset DISPLAY
. /root/probe-env.sh
mkdir -p /root/mres
O='open בראשית fixed page,turn 20 pages'
R=v45-20261229144852
cd /root/appdev && tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/daf_test.dart --release $R --cpu normal --data real --runs 3 --warm 3 --only "$O" --no-build --out /root/mres/dev-normal.tsv > /root/mres/dev-normal.log 2>&1; echo "dev-normal $?"
cd /root/app && tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/daf_test.dart --release $R --cpu normal --data real --runs 3 --warm 3 --only "$O" --no-build --out /root/mres/fix-normal.tsv > /root/mres/fix-normal.log 2>&1; echo "fix-normal $?"
export ACTION_PROBE_QUIET_NO_LAG=1
cd /root/appdev && tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/daf_test.dart --release $R --cpu weak --data real --runs 3 --warm 1 --only "$O" --no-build --out /root/mres/dev-weak.tsv > /root/mres/dev-weak.log 2>&1; echo "dev-weak $?"
cd /root/app && tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/daf_test.dart --release $R --cpu weak --data real --runs 3 --warm 1 --only "$O" --no-build --out /root/mres/fix-weak.tsv > /root/mres/fix-weak.log 2>&1; echo "fix-weak $?"
echo MEASURE_DONE
