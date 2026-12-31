#!/usr/bin/env bash
# usage: run_start.sh <bundle> <outdir> <cold|warm> <n>   (one core: taskset -c 0)
set -u
bundle=$1; out=$2; mode=$3; n=$4
. /opt/otzaria-probe-env.sh
root=/root/probe/root
export HOME=$root/home XDG_DATA_HOME=$root/home/.local/share LANG=he_IL.UTF-8 LC_ALL=he_IL.UTF-8 LANGUAGE=he DISPLAY=:99
mkdir -p "$out"
for i in $(seq 1 $n); do
  d=$out/$mode-$i; mkdir -p $d
  rm -rf $root/home && cp -a $root/home.base $root/home
  sync
  if [ "$mode" = cold ]; then echo 3 > /proc/sys/vm/drop_caches; fi
  sleep 2
  t0=$(date +%s%3N)
  PROBE_OUT=$d/probe.json taskset -c 0 "$bundle/otzaria" > $d/app.log 2>&1 & pid=$!
  python3 -I /root/probe/sample2.py $pid $d/threads.tsv 50 &
  sp=$!
  wait $sp
  kill -9 $pid 2>/dev/null; wait $pid 2>/dev/null
  echo "$t0" > $d/launch_epoch_ms
  echo "run $mode-$i done"
done
