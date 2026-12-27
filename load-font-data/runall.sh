#!/bin/bash
# load-font: dev = e34af2750, font = f14ef8c49, fh = font + load-hidden (5d32e38bf..c73895501 lib)
cd /home/user/m; mkdir -p r
for i in 1 2 3 4 5; do
  for v in dev font fh; do HT_NOMARK=1 ./htrun.sh /home/user/m/bundle-$v /home/user/m/r/$v$i; done
done
for v in dev font fh; do HT_NOMARK=1 ./htrun.sh /home/user/m/bundle-$v /home/user/m/r/${v}w1 weak; done
echo ALLDONE > /home/user/m/r/ALLDONE
