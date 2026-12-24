#!/bin/bash
# step 3 equality: base qa_build (no searches) vs patched qa_build_searching (searches all the time), 2000 books
bin() { ls -t /tmp/w/$1/rust/target/release/deps/qa_index_equality-* | grep -v '\.d$' | head -1; }
B=$(bin se-base); P=$(bin se-p); log=/tmp/w/m/eq.log
rm -rf /tmp/w/eq-B /tmp/w/eq-P
QA_DB=/tmp/w/db/seforim.db QA_DIR=/tmp/w/eq-B QA_BOOKS=2000 RUST_LOG=off $B --ignored --exact qa_build --nocapture 2>&1 | grep QA_BUILD >> $log
QA_DB=/tmp/w/db/seforim.db QA_DIR=/tmp/w/eq-P QA_BOOKS=2000 RUST_LOG=off $P --ignored --exact qa_build_searching --nocapture 2>&1 | grep QA_BUILD >> $log
QA_A=/tmp/w/eq-B QA_B=/tmp/w/eq-P RUST_LOG=off $P --ignored --exact qa_compare --nocapture 2>&1 | grep -E "^QA_" >> $log
echo EQ_DONE >> $log
