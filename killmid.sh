#!/bin/bash
# killmid.sh <delay-after-start> : kill -9 the merging process <delay> s after it opened the index, then reopen twice
D=/tmp/w/runs/u10/user; N=/tmp/w/native/libseforim.so; cd /tmp/w/sse/otzaria/demo; export PATH=/tmp/w/flutter/bin:$PATH
rm -rf $D && cp -r $D.bak $D
setsid dart run bin/killmid.dart $D $N hold > /tmp/w/runs/km.log 2>&1 & p=$!
until grep -q 'hold start' /tmp/w/runs/km.log; do sleep 0.05; done
sleep $1; kill -9 -$p; wait $p 2>/dev/null
echo "killed after $1 s: $(python3 -I /tmp/w/scripts/breakdown.py $D | head -1)"
dart run bin/killmid.dart $D $N reopen 2>&1 | grep 'reopen end'
dart run bin/killmid.dart $D $N reopen 2>&1 | grep 'reopen end'
