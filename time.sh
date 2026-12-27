#!/bin/bash
# time.sh <mode warm|cold> <weak 0|1> <round>
export PATH=/opt/flutter/bin:$PATH
for t in app br; do
  [ "$1" = cold ] && { sync; echo 3 > /proc/sys/vm/drop_caches; }
  reps=7; [ "$1" = cold ] && reps=1
  cmd="cd /tmp/$t && QA_DB=/tmp/dl/seforim.db QA_CASES=/tmp/ll/heavy.tsv QA_OUT=/tmp/ll/tm.$1.$2.$3.$t QA_REPS=$reps flutter test test/qa_links_test.dart"
  if [ "$2" = 1 ]; then
    bash -c "echo \$\$ > /sys/fs/cgroup/cpu/qaweak/tasks; echo \$\$ > /sys/fs/cgroup/cpuset/qaweak/tasks; $cmd" > /tmp/ll/tm.$1.$2.$3.$t.log 2>&1
  else
    bash -c "$cmd" > /tmp/ll/tm.$1.$2.$3.$t.log 2>&1
  fi
done
