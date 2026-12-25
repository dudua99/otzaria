#!/bin/bash
# moves every new otzaria process into the throttled blkio cgroup
while true; do
  for p in $(pgrep -x otzaria); do
    grep -q "^$p$" /sys/fs/cgroup/blkio/slowdisk/cgroup.procs 2>/dev/null || echo $p > /sys/fs/cgroup/blkio/slowdisk/cgroup.procs 2>/dev/null
  done
  sleep 0.05
done
