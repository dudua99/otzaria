#!/bin/bash
# interleaved base (B, /home/user/s3b) vs patched (P, /home/user/s3) launches of qa3_test.dart
# usage: series.sh <outdir> <quota: -1 = one full core | 40000 = weak> <pairs> [idle seconds]
M=$1; Q=$2; N=$3; IDLE=$4; mkdir -p $M
export PATH=/root/flutter/bin:$PATH
one() { k=$1; i=$2
  case $k in B) repo=/home/user/s3b;; P) repo=/home/user/s3;; esac
  /tmp/w/bin/threads.sh $M/thr-$k$i.txt & tp=$!
  env S3_INDEX=1 ${IDLE:+S3_IDLE=$IDLE} WEAK_QUOTA=$Q timeout 1500 $repo/tool/perf_probe/run_action_probe.sh \
    --scenario integration_test/action_probe/qa3_test.dart --cpu weak --runs 1 --warm ${WARM:-1} --no-build \
    ${IDLE:+--only 'scroll gemara'} --out $M/S-$k.tsv > $M/S-$k$i.log 2>&1
  kill $tp 2>/dev/null; wait $tp 2>/dev/null
  echo "$k$i $(date -u +%T) $(grep -E 'indexing' $M/S-$k$i.log | tr '\n' ' ' | cut -c1-300)" >> $M/series.txt
}
for i in $(seq 1 $N); do
  if [ $((i % 2)) = 1 ]; then one B $i; one P $i; else one P $i; one B $i; fi
done
echo SERIES_DONE >> $M/series.txt
