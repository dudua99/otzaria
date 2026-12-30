#!/bin/bash
# usage: harsh.sh <dir> <out> <runs> ; tester pinned to cpu 0, 4 stress workers on cpu 0
export PATH=/opt/flutter/bin:$PATH
cd $1
stress-ng --cpu 4 --taskset 0 --timeout 7200s >/dev/null 2>&1 &
S=$!
for i in $(seq 1 $3); do
  taskset -c 0 flutter test test/printing/printing_screen_divine_names_test.dart test/find_ref/find_ref_format_safety_test.dart > /tmp/fl/$2-$i.log 2>&1
  echo "run $i exit $? $(grep -oE '\+[0-9]+( ~[0-9]+)?( -[0-9]+)?: (All tests passed|Some tests failed)' /tmp/fl/$2-$i.log | tail -1)" >> /tmp/fl/$2.txt
done
kill $S
echo DONE >> /tmp/fl/$2.txt
