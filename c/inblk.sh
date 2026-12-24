#!/bin/bash
# run "$@" inside the blkio cgroup sv3 (100 MB/s reads on 254:0)
echo $$ > /sys/fs/cgroup/blkio/sv3/cgroup.procs
exec "$@"
