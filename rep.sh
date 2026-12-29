#!/bin/bash
# usage: rep.sh <dir> <n> <log>
export PATH=~/flutter/bin:$PATH
cd "$1"; N=$2; LOG=$3; : > $LOG
for i in $(seq 1 6); do (while :; do :; done) & done
trap 'kill $(jobs -p) 2>/dev/null' EXIT
for i in $(seq 1 $N); do
  s=$(date +%s)
  out=$(timeout 900 flutter test -j 2 --test-randomize-ordering-seed random test/semantic_search/semantic_drive_files_test.dart test/text_book/view/page_shape/page_shape_super_commentary_wait_test.dart 2>&1)
  rc=$?
  last=$(echo "$out" | grep -oE '\+[0-9]+( -[0-9]+)?: (All tests passed|Some tests failed)' | tail -1)
  fails=$(echo "$out" | grep -E '\[E\]$' | sed 's/^.*: //' | sort -u | tr '\n' '|')
  echo -e "$i\trc=$rc\t$(( $(date +%s)-s ))s\t$last\t$fails" >> $LOG
  [ $rc -ne 0 ] && echo "$out" > $LOG.fail$i
done
