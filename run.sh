# usage: run.sh <phase> <runs>
source /tmp/w/env.sh
export DISPLAY=:99
cd /home/user/otzaria
mkdir -p /tmp/w/out
timeout 1500 flutter drive --profile -d linux --driver test_driver/integration_test.dart --target integration_test/re8253b_perf_test.dart --dart-define=OUT=/tmp/w/out --dart-define=PHASE=$1 --dart-define=RUNS=${2:-6} > /tmp/w/drive_$1.log 2>&1
echo "exit $?" >> /tmp/w/drive_$1.log
