# usage: run.sh <worktree> <flutter_root> <label>
W=$1; export FLUTTER_ROOT_DIR=$2; L=$3
. /home/user/work/scripts/env.sh; export DISPLAY=:99
cd $W && mkdir -p /home/user/work/out
flutter drive --profile -d linux --driver=test_driver/perf_driver.dart --target=integration_test/perf_7777_test.dart --dart-define=PERF_OUT=/home/user/work/out --dart-define=PERF_LABEL=$L --dart-define=PERF_REPS=${4:-3} > /home/user/work/out/$L.drive.log 2>&1
echo "EXIT $?" >> /home/user/work/out/$L.drive.log
