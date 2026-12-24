#!/bin/bash
# copies app.log of the running launch (run-1 is reused by every launch of a kind) to app-<kind>-<start>.log
M=$1
while true; do
  for k in B P; do
    d=$M/S-$k.work/run-1
    [ -f $d/app.log ] || continue
    s=$(stat -c %W $d/home 2>/dev/null); [ "$s" = 0 -o -z "$s" ] && s=$(stat -c %Z $d/home)
    cp -f $d/app.log $M/app-$k-$s.log 2>/dev/null
  done
  [ -f $M/STOP ] && break
  grep -q SERIES_DONE $M/series.txt 2>/dev/null && break
  sleep 5
done
