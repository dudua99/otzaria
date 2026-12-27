# usage: run.sh <dir> <phase> <runs>
source /tmp/w/env.sh
export DISPLAY=:99
cd $1
mkdir -p /tmp/w/out
timeout 1800 flutter drive --profile -d linux --driver test_driver/integration_test.dart --target integration_test/re8253b_perf_test.dart --dart-define=OUT=/tmp/w/out --dart-define=PHASE=$2 --dart-define=RUNS=${3:-6} > /tmp/w/drive_$2.log 2>&1
echo "exit $?" >> /tmp/w/drive_$2.log
