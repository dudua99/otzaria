#!/bin/bash
cd /home/user/m
run() { rm -rf build/linux/x64/profile/bundle && cp -a /home/user/mr/bundle-$1 build/linux/x64/profile/bundle
  tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/joinb_test.dart --cpu $2 --data real --runs 1 --warm 2 --no-build --out /home/user/mr/r/$1-$2-$3.tsv > /home/user/mr/r/$1-$2-$3.out 2>&1; }
run br weak 3; run dev weak 3
echo DONE > /home/user/mr/r/WEAK3DONE
