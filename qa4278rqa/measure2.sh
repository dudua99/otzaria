source /opt/otzaria-probe-env.sh; export PATH=/opt/fl/flutter/bin:$PATH
S=integration_test/action_probe/scroll4278_test.dart
until grep -q ALLDONE /tmp/w/ap/progress.txt; do sleep 20; done
run() { cd /tmp/w/$1; bash tool/perf_probe/run_action_probe.sh --scenario $S --cpu $2 --runs 1 --warm 0 --no-build --out /tmp/w/ap/$1-$2.tsv >> /tmp/w/ap/$1-$2.log 2>&1; echo "$1 $2 exit $? $(date -u +%T)" >> /tmp/w/ap/progress.txt; }
for i in 1 2; do run probe normal; run probedev normal; done
echo ALLDONE2 >> /tmp/w/ap/progress.txt
kill -CONT $(cat /tmp/w/suite.pids); pkill -CONT -f flutter_tester
