#!/bin/bash
# 00-C load-hidden2: lh = perf/hidden-tab-font-load-hidden c73895501, lh2 = + buildWhen 80e32f292
cd /home/user/m; mkdir -p r2
for i in 1 2 3 4 5; do
  HT_NOMARK=1 ./htrun.sh /home/user/m/bundle-lh /home/user/m/r2/lh$i
  HT_NOMARK=1 ./htrun.sh /home/user/br/build/linux/x64/profile/bundle /home/user/m/r2/lh2$i
done
HT_NOMARK=1 ./htrun.sh /home/user/m/bundle-lh /home/user/m/r2/lhw1 weak
HT_NOMARK=1 ./htrun.sh /home/user/br/build/linux/x64/profile/bundle /home/user/m/r2/lh2w1 weak
echo ALLDONE
