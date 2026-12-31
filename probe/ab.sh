#!/usr/bin/env bash
# A/B: same path for both bundles; warm runs, alternating dev/fix
set -u
out=$1; n=$2
for i in $(seq 1 $n); do
  for side in dev fix; do
    src=/root/probe/bundle-ev; [ $side = fix ] && src=/root/probe/bundle-fix
    rm -rf /root/probe/bundle-run && cp -a $src /root/probe/bundle-run
    /root/probe/run_start2.sh /root/probe/bundle-run $out/$side warm 1 >/dev/null
    mv $out/$side/warm-1 $out/$side/warm-$i
    echo "$side $i done"
  done
done
