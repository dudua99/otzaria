#!/bin/bash
# samples thread names + cpu ticks of the running otzaria every 5 s -> $1
out=$1
while ! app=$(pgrep -nx otzaria); do sleep 0.2; done
while [ -d /proc/$app ]; do
  echo "== $(date +%s)" >> $out
  for t in /proc/$app/task/*; do
    s=$(cat $t/stat 2>/dev/null) || continue
    comm=$(cat $t/comm 2>/dev/null)
    # utime stime nice
    set -- ${s#*) }
    echo "${t##*/} $comm ${12} ${13} ${17}" >> $out
  done
  sleep 2
done
