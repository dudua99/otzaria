#!/bin/bash
# 00-C: interleaved real-app runs dev vs branch (bundles built with
# flutter build linux --profile -t tool/perf_probe/hidden_tabs_probe.dart)
cd /home/user/m
for i in 1 2 3 4 5; do
  for s in dev br; do HT_NOMARK=1 ./htrun.sh /home/user/$s/build/linux/x64/profile/bundle /home/user/m/r/$s$i; done
done
for i in 1 2; do
  for s in dev br; do HT_NOMARK=1 ./htrun.sh /home/user/$s/build/linux/x64/profile/bundle /home/user/m/r/${s}w$i weak; done
done
echo ALLDONE
