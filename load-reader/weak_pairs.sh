#!/usr/bin/env bash
# Interleaved dev/fix launches with prebuilt bundles (bundle-dev / bundle-fix), no rebuild.
cd /home/user/lr; export PATH=/home/user/flutter/bin:$PATH
cpu=${1:-weak}; n=${2:-3}; only=${3:-scroll just opened משנה ברורה@9000}
for i in $(seq 1 $n); do
  for side in dev fix; do
    rm -rf build/linux/x64/profile/bundle && cp -r /home/user/bundle-$side build/linux/x64/profile/bundle
    tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/load_reader_test.dart --cpu $cpu --data real \
      --runs 1 --warm 0 --no-build --only "$only" --out /home/user/ld/pair-$cpu-$side.tsv >> /home/user/logs/pairs-$cpu.log 2>&1
  done
done
echo PAIRSDONE >> /home/user/logs/pairs-$cpu.log
