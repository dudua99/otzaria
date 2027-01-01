#!/bin/bash
. /root/env.sh
export LANG=he_IL.UTF-8 LC_ALL=he_IL.UTF-8 LANGUAGE=he DISPLAY=:99 OTZARIA_DEBUG_OPEN_WINDOW_MS=25000 M43_N=${M43_N:-3} TZ=UTC
cd /root/app/build/linux/x64/debug/bundle && timeout ${T:-80} strace -f -tt -y -e trace=execve,clone,clone3,openat,pread64,pwrite64,read,write,fsync,fdatasync,rename,unlink,statx,newfstatat,access -o /root/st_$1.txt ./otzaria > /root/w43_$1.log 2>&1
echo "EXIT $?" >> /root/w43_$1.log
