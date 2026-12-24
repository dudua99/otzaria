#!/bin/bash
# usage: kill9.sh <test-binary> <outdir>
BIN=$1; OUT=$2; mkdir -p $OUT
for i in 1 2 3 4 5 6; do
  D=$OUT/run$i; rm -rf $D; mkdir -p $D
  QA_CHILD_DIR=$D $BIN qa_stress_tests::qa_child_index_forever --ignored --exact --test-threads 1 >$D/child.out 2>&1 &
  PID=$!
  # wait for the (2+i)-th commit to BEGIN
  target=$((3*(2+i)))
  while ! grep -q "BEGIN $target" $D/commits.log 2>/dev/null; do sleep 0.01; done
  sleep 0.0$((RANDOM%9))
  st=$(cat $D/commits.log)
  CH=$(pgrep -P $PID | head -1); kill -9 $PID $CH 2>/dev/null; pkill -9 -f "QA_CHILD_DIR=$D" 2>/dev/null; wait $PID 2>/dev/null
  pkill -9 -f qa_child_index_forever; sleep 0.3
  QA_CHILD_DIR=$D $BIN qa_stress_tests::qa_child_verify --ignored --exact --nocapture --test-threads 1 > $D/verify.out 2>&1
  echo "run$i killed at [$st] -> $(grep -E 'QA verify|test result' $D/verify.out | tr '\n' ' ')"
done
