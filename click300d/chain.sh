#!/bin/bash
for r in 1 2; do
  /tmp/w/xdo/run.sh /tmp/w/dev dev-weak$r weak 100
  /tmp/w/xdo/run.sh /tmp/w/wt br-weak$r weak 100
done
echo CHAIN DONE > /tmp/w/xdo/chain.done
