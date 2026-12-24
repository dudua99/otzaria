#!/bin/bash
cd /home/user/s3; export PATH=$HOME/flutter/bin:$PATH
M=/home/user/work/m3; mkdir -p $M
one() { k=$1; i=$2
  if [ $k = C ]; then /home/user/work/bin/renice.sh & rp=$!; fi
  S3_INDEX=1 S3_IDLE=40 timeout 900 /home/user/work/bin/run_probe_local.sh --scenario integration_test/action_probe/s3_scroll_test.dart --cpu weak --runs 1 --warm 0 $NB --library-cache /root/.cache/otzaria-noindex --out $M/S-$k.tsv > $M/S-$k$i.log 2>&1
  kill $rp 2>/dev/null; wait 2>/dev/null; NB=--no-build
  echo "$k$i $(grep -E 'indexing idle' $M/S-$k$i.log | cut -c1-200)" >> $M/series.txt
}
NB=
for i in 1 2 3; do one B $i; one C $i; done
echo SERIES_DONE >> $M/series.txt
