#!/bin/bash
# load-hidden3: dev = #8320 head 636ab8ad8, hh = perf/hidden-tab-font-load-hidden3 (load-hidden + load-hidden2/load-font on #8320)
cd /home/user/m; mkdir -p r
for i in 1 2 3 4 5; do
  for v in dev hh; do HT_NOMARK=1 ./htrun.sh /home/user/m/bundle-$v /home/user/m/r/$v$i; done
done
for v in dev hh; do HT_NOMARK=1 ./htrun.sh /home/user/m/bundle-$v /home/user/m/r/${v}w1 weak; done
echo ALLDONE > /home/user/m/r/ALLDONE
