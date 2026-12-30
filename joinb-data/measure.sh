#!/bin/bash
# alternating dev / br, normal x3 (with --count-builds) then weak x2 each
cd /home/user/m
run() { # side cpu i extra
  rm -rf build/linux/x64/profile/bundle && cp -a /home/user/mr/bundle-$1 build/linux/x64/profile/bundle
  tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/joinb_test.dart --cpu $2 --data real --runs 1 --warm 2 $4 --no-build --out /home/user/mr/r/$1-$2-$3.tsv > /home/user/mr/r/$1-$2-$3.out 2>&1
}
mkdir -p /home/user/mr/r
for i in 1 2 3; do run dev normal $i --count-builds; run br normal $i --count-builds; done
for i in 1 2; do run br weak $i; run dev weak $i; done
echo ALLDONE > /home/user/mr/r/ALLDONE
