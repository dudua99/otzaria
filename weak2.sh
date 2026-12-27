#!/bin/bash
echo $$ > /sys/fs/cgroup/cpu/lw/tasks; echo $$ > /sys/fs/cgroup/cpuset/lw/tasks; echo $$ > /sys/fs/cgroup/memory/lw/tasks
export LD_LIBRARY_PATH=/tmp/claude-0/zlib PATH=/opt/fl/flutter/bin:$PATH REAL_DB=~/.cache/otzaria-real-library/v44-20261218123905/books/seforim.db
cd /home/user/otzaria
for i in 1 2 3 4 5; do WHICH=laaz timeout 900 flutter test test/zz_scratch/dict_cost_test.dart 2>&1 | grep -E "DICT laaz (parse|lines)" | tr '\n' ' '; echo; done
