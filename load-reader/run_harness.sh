#!/usr/bin/env bash
# usage: run_harness.sh OUTFILE  (runs the bloc harness for the fixed case list)
out=$1; cd /home/user/lr; export PATH=/home/user/flutter/bin:$PATH
: > "$out"
for c in "בראשית|2|0|" "ברכות|13|0|" "משנה ברורה|703|0|" "משנה ברורה|703|9000|1" "שולחן ערוך, אורח חיים|61|2500|1"; do
  IFS='|' read -r b cat from nq <<< "$c"
  echo "### $b from=$from noquiet=$nq" >> "$out"
  env LD_LIBRARY_PATH=/tmp/zlib P_DB=/root/.cache/otzaria-real-library/v44-20261218123905/books/seforim.db \
    P_BOOK="$b" P_CAT=$cat P_FROM=$from ${nq:+P_NOQUIET=1} timeout 300 flutter test test/perf/lr_open_probe_test.dart 2>&1 \
    | grep -a -E "^(OPEN|VERSION|SCROLL|TABSWITCH)" >> "$out"
done
