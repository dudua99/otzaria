# usage: weak2.sh <repo dir> <log>
export PATH=/root/flutter/bin:$PATH
DIR=$1; LOG=$2
rm -f /tmp/w/go2 $LOG
cd $DIR
SG_LIB=/tmp/w/sg/compact43.db SG_OUT=$LOG SG_GO=/tmp/w/go2 flutter test test/_qa/comm3_qa_weak_test.dart > $LOG.run 2>&1 &
for i in $(seq 1 600); do sleep 1; grep -q "^pid " $LOG 2>/dev/null && break; done
P=$(grep -o "pid [0-9]*" $LOG | head -1 | cut -d' ' -f2)
for g in cpu blkio memory; do echo $P > /sys/fs/cgroup/$g/qaweak/cgroup.procs; done
taskset -a -p -c 0 $P > /dev/null
python3 -I -c "import os,sys; fd=os.open(sys.argv[1],os.O_RDONLY); os.posix_fadvise(fd,0,0,os.POSIX_FADV_DONTNEED); os.close(fd)" /tmp/w/sg/compact43.db
touch /tmp/w/go2
wait
