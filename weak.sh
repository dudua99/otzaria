#!/bin/bash
echo $$ > /sys/fs/cgroup/cpu/qaweak/tasks; echo $$ > /sys/fs/cgroup/cpuset/qaweak/tasks
export PATH=~/sdk/flutter/bin:$PATH
for i in 1 2 3; do for d in base otzaria; do cd /home/user/$d; echo -n "$d: "; flutter test --no-pub test/qa_cost_test.dart 2>&1 | grep -E "^entries=" ; done; done
