#!/bin/bash
# usage: runcg2.sh <name> <limitMB> <hogMB> <ROUNDS> <REPEAT> <IOPS>
set -u
N=$1; L=$2; H=$3; R=$4; P=$5; IOPS=$6
BG=/sys/fs/cgroup/blkio/m2_$N; CG=/sys/fs/cgroup/memory/m2_$N; CP=/sys/fs/cgroup/cpuset/m2_$N
mkdir -p $BG $CG $CP
if [ $IOPS -gt 0 ]; then echo "254:0 $IOPS" > $BG/blkio.throttle.read_iops_device; echo "254:0 $IOPS" > $BG/blkio.throttle.write_iops_device; echo "254:0 104857600" > $BG/blkio.throttle.read_bps_device; fi
echo 3 > $CG/memory.move_charge_at_immigrate
echo $((L*1024*1024)) > $CG/memory.limit_in_bytes
echo 0-1 > $CP/cpuset.cpus; cat /sys/fs/cgroup/cpuset/cpuset.mems > $CP/cpuset.mems
GO=/root/go_$N; rm -f $GO
export PATH=/root/sdk/flutter/bin:$PATH
cd /home/user/otzaria
LOG=/root/r2_$N.log
WAITGO=$GO LD_LIBRARY_PATH=/root/zlib OTZARIA_DB=/root/lib44/seforim.db ROUNDS=$R REPEAT=$P timeout 7000 flutter test test/perf7789/open_7789z_test.dart -r expanded > $LOG 2>&1 &
FP=$!
until grep -q '\[7789\] waiting pid=' $LOG; do sleep 1; kill -0 $FP 2>/dev/null || exit 1; done
TP=$(grep -o 'waiting pid=[0-9]*' $LOG | head -1 | cut -d= -f2)
( echo $BASHPID > $CG/cgroup.procs; echo $BASHPID > $CP/cgroup.procs; echo $BASHPID > $BG/cgroup.procs; [ $H -gt 0 ] && exec python3 /root/hog.py $H ) >> /root/hog_$N.log 2>&1 &
HP=$!
sleep 20
for t in $(ls /proc/$TP/task); do echo $t > $CG/tasks; echo $t > $CP/tasks; echo $t > $BG/tasks; done
sync; echo 3 > /proc/sys/vm/drop_caches
S=$(date +%s); touch $GO
wait $FP; echo "[7789] EXIT rc=$? measuredWall=$(( $(date +%s)-S ))s" >> $LOG
kill $HP 2>/dev/null
echo "maxusage=$(( $(cat $CG/memory.max_usage_in_bytes)/1048576 ))MB" >> $LOG
grep -E '^(swap|pgmajfault) ' $CG/memory.stat >> $LOG; grep Total $BG/blkio.throttle.io_serviced >> $LOG
