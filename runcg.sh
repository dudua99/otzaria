#!/bin/bash
# usage: runcg.sh <name> <limitMB> <hogMB> <ROUNDS> <REPEAT>
set -u
N=$1; L=$2; H=$3; R=$4; P=$5; IOPS=${6:-0}
BG=/sys/fs/cgroup/blkio/m7789_$N; mkdir -p $BG
if [ $IOPS -gt 0 ]; then echo "254:0 $IOPS" > $BG/blkio.throttle.read_iops_device; echo "254:0 $IOPS" > $BG/blkio.throttle.write_iops_device; echo "254:0 104857600" > $BG/blkio.throttle.read_bps_device; fi
CG=/sys/fs/cgroup/memory/m7789_$N; CP=/sys/fs/cgroup/cpuset/m7789_$N
mkdir -p $CG $CP
echo $((L*1024*1024)) > $CG/memory.limit_in_bytes
echo 60 > $CG/memory.swappiness
echo 0-1 > $CP/cpuset.cpus; cat /sys/fs/cgroup/cpuset/cpuset.mems > $CP/cpuset.mems
sync; echo 3 > /proc/sys/vm/drop_caches
export PATH=/root/sdk/flutter/bin:$PATH
cd /home/user/otzaria
(
 echo $BASHPID > $CG/cgroup.procs; echo $BASHPID > $CP/cgroup.procs; echo $BASHPID > $BG/cgroup.procs
 if [ $H -gt 0 ]; then python3 /root/hog.py $H & HP=$!; sleep 15; fi
 S=$(date +%s)
 LD_LIBRARY_PATH=/root/zlib OTZARIA_DB=/root/lib44/seforim.db ROUNDS=$R REPEAT=$P timeout 5400 flutter test test/perf7789/open_7789z_test.dart -r expanded
 echo "[7789] EXIT rc=$? wall=$(( $(date +%s)-S ))s"
 [ $H -gt 0 ] && kill $HP
) > /root/r_$N.log 2>&1
echo "maxusage=$(( $(cat $CG/memory.max_usage_in_bytes)/1048576 ))MB failcnt=$(cat $CG/memory.failcnt)" >> /root/r_$N.log
grep -E "Total" $BG/blkio.throttle.io_serviced >> /root/r_$N.log; grep -E 'pgmajfault|^swap ' $CG/memory.stat >> /root/r_$N.log
