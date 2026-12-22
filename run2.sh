#!/bin/bash
echo $$ > /sys/fs/cgroup/memory/p7877/cgroup.procs
unset RUST_BACKTRACE RUST_LIB_BACKTRACE; export PATH=/root/flutter/bin:$PATH
cd /home/user/otzaria
PROBE_CYCLES=c PROBE_INDEXING=1 PROBE_INDEX=/root/probe_index3 exec taskset -c 0,1 flutter test test/probe/probe_7877_wake_test.dart
