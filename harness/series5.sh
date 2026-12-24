#!/bin/bash
until grep -q SERIES_DONE /tmp/w/m1/series.txt 2>/dev/null; do sleep 10; done
sed -i 's/^SERIES_DONE$/SERIES4_DONE/' /tmp/w/m1/series.txt
nohup /tmp/w/bin/keeplogs.sh /tmp/w/m1 >/dev/null 2>&1 &
M=/tmp/w/m1; Q=-1
source /opt/otzaria-probe-env.sh
export PATH=/opt/f350/flutter/bin:$PATH
one() { k=$1; i=$2; repo=/tmp/w/app$k
  env S3_INDEX=1 WEAK_QUOTA=$Q timeout 1500 $repo/tool/perf_probe/run_action_probe.sh \
    --scenario integration_test/action_probe/qa3_test.dart --cpu weak --runs 1 --warm 1 --no-build \
    --out $M/S-$k.tsv > $M/S-$k$i.log 2>&1
  echo "$k$i $(date -u +%T) exit=$? $(grep -E 'indexing' $M/S-$k$i.log | tr '\n' ' ' | cut -c1-300)" >> $M/series.txt
}
one B 5; one P 5
echo SERIES_DONE >> $M/series.txt
