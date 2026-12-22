#!/bin/bash
# cycle c: freeze, squeeze into swap through a memory cgroup, restore, continue
S=/root/probe_sync; CG=/sys/fs/cgroup/memory/p7877
while [ ! -f $S/ready_c ]; do sleep 1; done
P=$(cat $S/ready_c); rm $S/ready_c
echo "$(date -u +%T) moved to cgroup: $(cat $CG/memory.usage_in_bytes)"; echo "$(date -u +%T) STOP $P"; kill -STOP $P
grep -E 'VmRSS|VmSwap|RssAnon|RssFile' /proc/$P/status
echo 64M > $CG/memory.limit_in_bytes 2>&1; echo "$(date -u +%T) squeezed rc=$?"
grep -E 'VmRSS|VmSwap|RssAnon|RssFile' /proc/$P/status
sync; echo 3 > /proc/sys/vm/drop_caches
sleep ${SLEEP:-120}
echo 4G > $CG/memory.limit_in_bytes; kill -CONT $P; echo "$(date -u +%T) CONT"; touch $S/go_c
sleep 5; grep -E 'VmRSS|VmSwap' /proc/$P/status
