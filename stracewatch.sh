#!/bin/bash
# attaches strace to the app when the probe logs "<action>: act"; stops after 18 s
log=$1; out=$2; action=$3
while ! grep -aq "$action: act" "$log" 2>/dev/null; do sleep 0.05; done
pid=$(pgrep -ox otzaria)
timeout 18 strace -f -tt -T -y -e trace=pread64,read,preadv,mmap -p $pid -o $out
