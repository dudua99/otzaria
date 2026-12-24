#!/bin/bash
# btn-comm3 F: dev vs fix, normal + weak, 5 launches x (1 cold + 5 warm).
source /opt/otzaria-probe-env.sh
export PATH=/opt/flutter/bin:$PATH
cd /tmp/w/probe
P="tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/comm3_tab_test.dart --data real --warm 5 --library-cache /tmp/w/lib"
for side in dev fix; do
  cp /tmp/w/bloc_$side.dart lib/text_book/bloc/text_book_bloc.dart
  rm -f /tmp/w/linkreads.log
  $P --cpu normal --runs 5 --count-builds --out /tmp/w/res/$side-normal.tsv > /tmp/w/res/$side-normal.log 2>&1
  mv /tmp/w/linkreads.log /tmp/w/res/$side-normal-linkreads.log
  $P --cpu weak --runs 5 --no-build --out /tmp/w/res/$side-weak.tsv > /tmp/w/res/$side-weak.log 2>&1
  mv /tmp/w/linkreads.log /tmp/w/res/$side-weak-linkreads.log
done
cp /tmp/w/bloc_fix.dart lib/text_book/bloc/text_book_bloc.dart
echo ALLDONE > /tmp/w/res/ALLDONE
