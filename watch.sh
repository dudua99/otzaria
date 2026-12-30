#!/bin/bash
# usage: watch.sh <shots dir>; captures when ready_<name>.txt appears
D=$1; mkdir -p $D; echo "$(date +%T) watching $D" >> $D/watch.log
while true; do
  for r in $D/ready_*.txt; do
    [ -e "$r" ] || continue
    n=$(basename $r .txt); n=${n#ready_}
    [ -e $D/done_$n.txt ] && continue
    wid=$(xdotool search --onlyvisible --class otzaria 2>/dev/null | tail -1)
    if [ -n "$wid" ]; then import -window $wid $D/$n.png; else import -window root $D/$n.png; fi
    echo "$(date +%T.%N | cut -c1-12) captured $n wid=$wid size=$(identify -format %wx%h $D/$n.png)" >> $D/watch.log
    touch $D/done_$n.txt
  done
  [ -e $D/finished.txt ] && { echo "$(date +%T) finished" >> $D/watch.log; exit 0; }
  sleep 0.2
done
