#!/bin/bash
cd /root/w/app
source /opt/otzaria-probe-env.sh; export PATH=/opt/flutter/bin:$PATH
P=tool/perf_probe/run_action_probe.sh
S=integration_test/action_probe/reader3_scroll_test.dart
side() { # label commit
  git checkout -q --detach "$2"
  bash $P --scenario $S --cpu normal --runs 1 --warm 0 --count-builds --out /root/w/ap/$1-count.tsv
  bash $P --scenario $S --cpu normal --runs 5 --warm 0 --only 'scroll gemara,scroll shulchan aruch' --no-build --out /root/w/ap/$1-normal.tsv
  echo "SIDE $1 DONE $(date -u +%T)"
}
weak() {
  git checkout -q --detach "$2"
  bash $P --scenario $S --cpu weak --runs 5 --warm 0 --only 'scroll gemara,scroll shulchan aruch' --out /root/w/ap/$1-weak.tsv
  echo "WEAK $1 DONE $(date -u +%T)"
}
side dev b872addec
side r3 63ebf511d
git checkout -q --detach 63ebf511d
ACTION_PROBE_DUMP=/root/w/ap/equal.txt bash $P --scenario integration_test/action_probe/reader3_equal_test.dart --cpu normal --runs 1 --warm 0 --out /root/w/ap/equal.tsv
echo "EQUAL DONE $(date -u +%T)"
weak r3 63ebf511d
weak dev b872addec
git checkout -q perf/reader-scroll-batches-btn-reader3
echo ALLDONE
