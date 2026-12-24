source /opt/otzaria-probe-env.sh; export PATH=/opt/fl/flutter/bin:$PATH
S=integration_test/action_probe/scroll4278_test.dart
run() { # side cpu
  cd /tmp/w/$1
  bash tool/perf_probe/run_action_probe.sh --scenario $S --cpu $2 --runs 1 --warm 0 --no-build --out /tmp/w/ap/$1-$2.tsv >> /tmp/w/ap/$1-$2.log 2>&1
  echo "$1 $2 exit $? $(date -u +%T)" >> /tmp/w/ap/progress.txt
}
for i in 1 2 3; do run probedev normal; run probe normal; done
for i in 1 2 3 4; do run probe weak; run probedev weak; done
echo ALLDONE >> /tmp/w/ap/progress.txt
