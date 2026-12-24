#!/bin/bash
# chain3.sh: weak, 100 real double clicks per launch, rotating order dev / branch (wt) / 300d (b300)
R=/root/w/xdo/run.sh
$R /root/w/dev dev-weak1 weak 100;  echo "dev1 $(date -u +%T)" >> /root/w/xdo/chain.progress
$R /root/w/wt  br-weak1 weak 100;   echo "br1 $(date -u +%T)" >> /root/w/xdo/chain.progress
$R /root/w/b300 b300-weak1 weak 100; echo "b300-1 $(date -u +%T)" >> /root/w/xdo/chain.progress
$R /root/w/wt  br-weak2 weak 100;   echo "br2 $(date -u +%T)" >> /root/w/xdo/chain.progress
$R /root/w/b300 b300-weak2 weak 100; echo "b300-2 $(date -u +%T)" >> /root/w/xdo/chain.progress
$R /root/w/dev dev-weak2 weak 100;  echo "dev2 $(date -u +%T)" >> /root/w/xdo/chain.progress
echo CHAIN DONE >> /root/w/xdo/chain.progress
