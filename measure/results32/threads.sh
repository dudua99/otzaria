#!/bin/bash
# sample per-thread-name CPU ticks of the otzaria process every 0.5s into $1 (name ticks)
out=$1; : > $out
while true; do
  pid=$(pgrep -x otzaria | head -1)
  [ -n "$pid" ] || { sleep 0.5; continue; }
  ts=$(date +%s.%N)
  for t in /proc/$pid/task/*; do
    read -r line < $t/stat 2>/dev/null || continue
    name=$(cat $t/comm 2>/dev/null)
    rest=${line##*) }
    set -- $rest
    echo "$ts $pid ${t##*/} $name $((${12}+${13}))" >> $out
  done
  sleep 0.5
done
