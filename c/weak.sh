#!/bin/bash
# weak profile: one core, 40% of it (cgroup v1 cpu quota 40ms/100ms); optional blkio throttle with HDD=1
echo $$ > /sys/fs/cgroup/cpu/sv3w/cgroup.procs
[ -n "$HDD" ] && echo $$ > /sys/fs/cgroup/blkio/sv3/cgroup.procs
exec taskset -c 0 "$@"
