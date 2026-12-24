#!/bin/bash
cd /home/user/s3; export PATH=$HOME/flutter/bin:$PATH
M=/home/user/work/m2
one() { # kind i
  k=$1; i=$2
  /home/user/work/bin/threads.sh $M/thr-$k$i.txt & tp=$!
  if [ $k = C ]; then /home/user/work/bin/renice.sh & rp=$!; fi
  if [ $k = A ]; then cache=/root/.cache/otzaria-real-library; idx=0; else cache=/root/.cache/otzaria-noindex; idx=1; fi
  S3_INDEX=$idx timeout 900 /home/user/work/bin/run_probe_local.sh --scenario integration_test/action_probe/s3_scroll_test.dart --cpu weak --runs 1 --warm 0 --no-build --library-cache $cache --out $M/S-$k.tsv > $M/S-$k$i.log 2>&1
  kill $tp $rp 2>/dev/null; wait 2>/dev/null
  echo "$k$i $(grep -E 'indexing' $M/S-$k$i.log | tr '\n' ' ' | cut -c1-200)" >> $M/series.txt
}
mkdir -p $M; for i in 1 2 3 4 5; do one B $i; one C $i; [ $i -le 2 ] && one A $i; done
echo SERIES_DONE >> $M/series.txt
