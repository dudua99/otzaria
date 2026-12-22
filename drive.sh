#!/bin/bash
S=/root/probe_sync
for c in a b; do
  while [ ! -f $S/ready_$c ]; do sleep 1; done
  P=$(cat $S/ready_$c); rm $S/ready_$c
  echo "$(date -u +%T) STOP $P cycle $c"; kill -STOP $P
  if [ $c = b ]; then sync; echo 3 > /proc/sys/vm/drop_caches && echo "$(date -u +%T) drop_caches done"; fi
  sleep ${SLEEP:-300}
  kill -CONT $P; echo "$(date -u +%T) CONT"; touch $S/go_$c
done
