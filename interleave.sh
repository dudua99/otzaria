#!/bin/bash
# interleave.sh <n> <outdir>: dev, branch, dev, branch ... weak, --warm 2, 1 launch each
n=$1; out=$2; mkdir -p $out
acts='open nav panel,close nav panel,drag nav panel edge,open commentary panel,close commentary panel'
export PATH=$HOME/sdk/flutter/bin:$PATH
for i in $(seq 1 $n); do
  for side in base qa; do
    (cd /home/user/$side && QA_REOPEN=0 tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/nav2qa_test.dart \
      --cpu weak --runs 1 --warm 2 --no-build --only "$acts" --out $out/$side-$i.tsv) > $out/$side-$i.log 2>&1
    echo "$(date -u +%T) $side $i exit $?" >> $out/progress.txt
  done
done
echo ALLDONE >> $out/progress.txt
