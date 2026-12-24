#!/bin/bash
# interleaved base (B) vs step1+2 (P) launches of qa3_test.dart while "index now" runs
# usage: series.sh <outdir> <quota: -1 = one full core | 40000 = weak> <pairs>
M=$1; Q=$2; N=$3; mkdir -p $M
source /opt/otzaria-probe-env.sh
export PATH=/opt/f350/flutter/bin:$PATH
one() { k=$1; i=$2; repo=/tmp/w/app$k
  env S3_INDEX=1 WEAK_QUOTA=$Q timeout 1500 $repo/tool/perf_probe/run_action_probe.sh \
    --scenario integration_test/action_probe/qa3_test.dart --cpu weak --runs 1 --warm 1 --no-build \
    --out $M/S-$k.tsv > $M/S-$k$i.log 2>&1
  echo "$k$i $(date -u +%T) exit=$? $(grep -E 'indexing' $M/S-$k$i.log | tr '\n' ' ' | cut -c1-300)" >> $M/series.txt
}
for i in $(seq 1 $N); do
  if [ $((i % 2)) = 1 ]; then one B $i; one P $i; else one P $i; one B $i; fi
done
echo SERIES_DONE >> $M/series.txt
