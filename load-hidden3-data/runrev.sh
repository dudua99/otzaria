#!/bin/bash
# reverse order check: hh first, then dev
cd /home/user/m
for i in 6 7 8; do
  for v in hh dev; do HT_NOMARK=1 ./htrun.sh /home/user/m/bundle-$v /home/user/m/r/$v$i; done
done
echo > /home/user/m/r/REVDONE
