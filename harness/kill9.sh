#!/bin/bash
# kill -9 during a commit of qa_build_searching (P tree), then compare with a clean build of the committed books
bin() { ls -t /tmp/w/$1/rust/target/release/deps/qa_index_equality-* | grep -v '\.d$' | head -1; }
P=$(bin se-p); out=/tmp/w/m/kill9.log
for delay in 0.05 0.4 0.9; do
  dir=/tmp/w/k9-$delay; ref=/tmp/w/k9ref-$delay; rm -rf $dir $ref
  QA_DB=/tmp/w/db/seforim.db QA_DIR=$dir QA_BOOKS=400 RUST_LOG=off $P --ignored --exact qa_build_searching --nocapture > /tmp/w/m/k9-$delay.out 2>&1 &
  pid=$!
  until grep -q "BEGIN_COMMIT 6 " /tmp/w/m/k9-$delay.out 2>/dev/null; do sleep 0.01; done
  sleep $delay; kill -9 $pid; wait $pid 2>/dev/null
  last=$(grep END_COMMIT /tmp/w/m/k9-$delay.out | tail -1)
  began=$(grep BEGIN_COMMIT /tmp/w/m/k9-$delay.out | tail -1)
  books=$(echo "$last" | sed 's/.*books=\([0-9]*\).*/\1/')
  QA_DB=/tmp/w/db/seforim.db QA_DIR=$ref QA_BOOKS=$books RUST_LOG=off $P --ignored --exact qa_build --nocapture 2>&1 | grep QA_BUILD >> $out
  res=$(QA_A=$dir QA_B=$ref RUST_LOG=off $P --ignored --exact qa_compare --nocapture 2>&1 | grep -E "QA_RESULT|QA_DOCS|panicked")
  echo "delay=$delay last_began=[$began] last_ended=[$last] vs_last_ended: $res" >> $out
  case "$res" in *"docs_equal=true doc_hash_equal=true"*) ;; *)
    books2=$(echo "$began" | sed 's/.*books=\([0-9]*\).*/\1/'); rm -rf $ref
    QA_DB=/tmp/w/db/seforim.db QA_DIR=$ref QA_BOOKS=$books2 RUST_LOG=off $P --ignored --exact qa_build --nocapture 2>&1 | grep QA_BUILD >> $out
    res2=$(QA_A=$dir QA_B=$ref RUST_LOG=off $P --ignored --exact qa_compare --nocapture 2>&1 | grep -E "QA_RESULT|QA_DOCS|panicked")
    echo "delay=$delay vs_last_began (the killed commit reached disk): $res2" >> $out;;
  esac
done
echo KILL9_DONE >> $out
