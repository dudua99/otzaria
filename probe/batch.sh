#!/bin/bash
unset RUST_BACKTRACE RUST_LIB_BACKTRACE
cd /home/user/probe
for i in 1 2 3 4 5; do
  for v in none acr,ara fonts; do tools/run_one.sh runs/normal-$v-$i normal $v 30; done
  tools/run_one.sh runs/weak-none-$i weak none 40
done
echo BATCH_DONE
