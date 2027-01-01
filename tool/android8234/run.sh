#!/usr/bin/env bash
# android8234b: runs the integration test on the emulator and performs every
# "[TAP] n x y" it writes to logcat as a real touch (adb shell input tap).
# Not for the PR.
set -u
out=build/a8234
mkdir -p "$out"
log="$out/test.log"
live="$out/live.txt"
: > "$log"
: > "$live"
adb wait-for-device
adb shell wm size; adb shell wm density
adb logcat -c
adb logcat -v raw -s flutter:I > "$live" 2>&1 &
logcat_pid=$!
(flutter test integration_test/back_button_touch_8234_test.dart -d emulator-5554 \
   --flavor direct --no-pub -r expanded > "$log" 2>&1; echo $? > "$out/exit") &
last=0
start=$(date +%s)
said_wait=0
while [ ! -f "$out/exit" ]; do
  while read -r n x y; do
    if [ "$n" -gt "$last" ]; then
      adb shell input tap "$x" "$y"
      echo "tapped $n $x $y"
      last=$n
    fi
  done < <(grep -ao '\[TAP\] [0-9]* [0-9]* [0-9]*' "$live" | sed 's/\[TAP\] //')
  sleep 0.2
  now=$(date +%s)
  if [ "$last" -eq 0 ] && [ "$said_wait" -eq 0 ] && grep -aq '\[CFG\]' "$live"; then
    echo "first CFG seen after $((now - start)) s"; said_wait=1
  fi
  if [ $((now - start)) -gt 3000 ]; then echo "timeout" >> "$log"; break; fi
done
kill "$logcat_pid" 2>/dev/null || true
echo "===== lines of the test (logcat) ====="
grep -aE '\[(CFG|CAL|HIT|RESULT|TAP)\]' "$live" | head -400
echo "===== last lines of flutter test ====="
grep -aE 'All tests passed|Some tests failed|\[E\]|EXCEPTION|Expected|Actual' "$log" | head -60
tail -20 "$log"
if ! grep -aq '\[TAP\]' "$live"; then
  echo "===== no TAP in logcat: tail of logcat ====="
  tail -60 "$live"
fi
adb exec-out screencap -p > "$out/last.png" || true
exit "$(cat "$out/exit" 2>/dev/null || echo 1)"
