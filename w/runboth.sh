source /tmp/sh/env.sh
cd /home/user/dev8706
rm -rf /tmp/shots_before /tmp/shots_after /tmp/out; mkdir -p /tmp/shots_before /tmp/shots_after /tmp/out
git checkout -q --detach 672cd162e
bash /tmp/sh/shot_watch.sh /tmp/shots_before /tmp/out before &
flutter test integration_test/shots_8590_test.dart -d linux --timeout none --dart-define=SHOTS_DIR=/tmp/shots_before --dart-define=PHASE=before > /tmp/sh/run_before.log 2>&1
wait
git checkout -q --detach 2d97c1e7e
bash /tmp/sh/shot_watch.sh /tmp/shots_after /tmp/out after &
flutter test integration_test/shots_8590_test.dart -d linux --timeout none --dart-define=SHOTS_DIR=/tmp/shots_after --dart-define=PHASE=after > /tmp/sh/run_after.log 2>&1
wait
echo BOTH-DONE
