#!/bin/bash
# chain.sh: interleaved weak runs dev / b300 (300d rebased), 100 double clicks each
for r in 1 2 3; do
  /root/w/xdo/run.sh /root/w/dev dev-weak$r weak 100
  /root/w/xdo/run.sh /root/w/b300 b300-weak$r weak 100
  echo "round $r done $(date -u +%T)" >> /root/w/xdo/chain.progress
done
echo CHAIN DONE >> /root/w/xdo/chain.progress
