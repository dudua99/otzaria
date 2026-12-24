#!/bin/bash
# qa_inversion interleaved B (e5b040a) / F (step 1) / P (step 1 + priority patch), one core
out=/tmp/w/m/inv.tsv; log=/tmp/w/m/inv.log
bin() { ls -t /tmp/w/$1/rust/target/release/deps/qa_index_equality-* | grep -v '\.d$' | head -1; }
B=$(bin se-base); F=$(bin se); P=$(bin se-p)
echo -e "tree\tduty\trep\tline" > $out
for rep in 1 2; do for duty in 0 50 100; do for t in B F P; do
  b=${!t}
  line=$(QA_DB=/tmp/w/db/seforim.db QA_DIR=/tmp/w/qa-idx-$t QA_BOOKS=300 QA_DUTY=$duty RUST_LOG=off taskset -c 0 $b --ignored --exact qa_inversion --nocapture 2>&1 | grep QA_INV)
  echo -e "$t\t$duty\t$rep\t$line" | tee -a $out >> $log
done; done; done
echo INV_DONE >> $log
