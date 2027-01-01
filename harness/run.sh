#!/usr/bin/env bash
# android8234: runs the integration test on the emulator and performs every
# "[TAP] n x y" it prints as a real touch (adb shell input tap). Not for the PR.
set -u
out=build/a8234
mkdir -p "$out"
log="$out/test.log"
: > "$log"
adb wait-for-device
adb shell wm size; adb shell wm density
adb logcat -c
(flutter test integration_test/back_button_touch_8234_test.dart -d emulator-5554 \
   --flavor direct --no-pub -r expanded > "$log" 2>&1; echo $? > "$out/exit") &
done=0
start=$(date +%s)
while [ ! -f "$out/exit" ]; do
  while read -r n x y; do
    if [ "$n" -gt "$done" ]; then
      adb shell input tap "$x" "$y"
      echo "tapped $n $x $y" >> "$out/taps.txt"
      done=$n
    fi
  # print() of the test reaches flutter test only at the end: read the app's file.
  done < <(adb shell run-as org.otzaria.otzaria cat cache/a8234_taps.txt 2>/dev/null | grep -ao '\[TAP\] [0-9]* [0-9]* [0-9]*' | sed 's/\[TAP\] //')
  sleep 0.2
  if [ $(( $(date +%s) - start )) -gt 3000 ]; then echo "timeout" >> "$log"; break; fi
done
grep -aE '\[(CFG|CAL|HIT|RESULT)\]|All tests passed|Some tests failed|EXCEPTION|Error' "$log" | sed 's/^.*flutter[^:]*: //' > "$out/summary.txt" || true
cat "$out/summary.txt"
adb logcat -d -s flutter:I > "$out/logcat.txt" 2>/dev/null || true
adb exec-out screencap -p > "$out/last.png" || true
exit "$(cat "$out/exit" 2>/dev/null || echo 1)"
