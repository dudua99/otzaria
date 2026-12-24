#!/bin/bash
# builds the release qa test binary of each tree; prints its path
for t in se-base se-p se; do
  (cd /tmp/w/$t/rust && cargo test --release --test qa_index_equality --no-run 2>&1 | tail -3) > /tmp/w/m/build-$t.log 2>&1
done
echo BUILD_DONE >> /tmp/w/m/build-se.log
