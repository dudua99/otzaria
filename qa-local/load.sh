#!/bin/bash
bin() { ls -t /tmp/w/$1/rust/target/release/deps/qa_index_equality-* | grep -v '\.d$' | head -1; }
B=$(bin se-base); F=$(bin se); P=$(bin se-p); log=/tmp/w/m/load.log
for rep in 1 2; do for duty in 50 100; do for t in B F P; do b=${!t}
  line=$(QA_DB=/tmp/w/db/seforim.db QA_DIR=/tmp/w/qa-load-$t QA_DUTY=$duty QA_SEARCHES=40 RUST_LOG=off taskset -c 0 $b --ignored --exact qa_search_load --nocapture 2>&1 | grep QA_LOAD)
  echo -e "$t\t$duty\t$rep\t$line" >> $log
done; done; done
echo LOAD_DONE >> $log
for t in F P; do b=${!t}
  QA_DB=/tmp/w/db/seforim.db QA_DIR=/tmp/w/qa-mut-$t RUST_LOG=off taskset -c 0 $b --ignored --exact qa_mut_calls --nocapture 2>&1 | grep QA_MUT | sed "s/^/$t /" >> /tmp/w/m/mut.log
done
echo MUT_DONE >> /tmp/w/m/mut.log
