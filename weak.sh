#!/bin/bash
echo $$ > /sys/fs/cgroup/cpu/lw/tasks; echo $$ > /sys/fs/cgroup/cpuset/lw/tasks; echo $$ > /sys/fs/cgroup/memory/lw/tasks
export PATH=/opt/fl/flutter/bin:$PATH REAL_DB=~/.cache/otzaria-real-library/v44-20261218123905/books/seforim.db TCASES=/tmp/claude-0/probe/tcases.txt
for cold in 0 1; do for side in base otzaria; do cd /home/user/$side; REPS=$([ $cold = 1 ] && echo 3 || echo 5) COLD=$cold OUT=/tmp/claude-0/probe/w_${side}_c$cold.tsv timeout 3000 flutter test test/zz_probe/links_timing_test.dart 2>&1 | grep -E "All tests|Some tests"; done; done
echo WEAKDONE
