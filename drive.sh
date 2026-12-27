# usage: drive.sh <dir> <phase>
source /tmp/w/env.sh
export DISPLAY=:99
cd $1
mkdir -p /tmp/w/out
timeout 2400 flutter drive --profile --no-pub -d linux --driver test_driver/integration_test.dart --target integration_test/thumb_probe_test.dart --dart-define=OUT=/tmp/w/out --dart-define=PHASE=$2 --dart-define=RUNS=3 > /tmp/w/drive_$2.log 2>&1
echo "exit $?" >> /tmp/w/drive_$2.log
