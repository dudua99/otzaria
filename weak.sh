# usage: weak.sh <src.db> <log> [nolimit]
set -u
export PATH=/root/flutter/bin:$PATH
SRC=$1; LOG=$2; MODE=${3:-weak}
rm -f /tmp/w/go $LOG
cd /home/user/otzaria
SG_SRC=$SRC SG_OUT=$LOG SG_GO=/tmp/w/go flutter test test/_qa/qa_weak_test.dart > $LOG.run 2>&1 &
for i in $(seq 1 600); do sleep 1; grep -q "^.* pid " $LOG 2>/dev/null && break; done
P=$(grep -o "pid [0-9]*" $LOG | head -1 | cut -d' ' -f2)
if [ "$MODE" = weak ]; then
  for g in cpu blkio memory; do echo $P > /sys/fs/cgroup/$g/qaweak/cgroup.procs; done
  taskset -a -p -c 0 $P > /dev/null
fi
echo "mode $MODE pid $P cgroups: $(grep -E 'cpu:|blkio|memory' /proc/$P/cgroup | tr '\n' ' ') affinity $(taskset -p $P)" >> $LOG
python3 -I -c "import os,sys; fd=os.open(sys.argv[1],os.O_RDONLY); os.posix_fadvise(fd,0,0,os.POSIX_FADV_DONTNEED); os.close(fd)" $SRC
touch /tmp/w/go
wait
