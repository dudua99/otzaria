#!/bin/bash
# killrun.sh <name> <secs into merge>: fresh build, kill -9 the test process N seconds after merging starts
n=$1; s=$2; cd /home/user/otzaria; export PATH=$HOME/flutter/bin:$PATH
rm -rf ~/idx_$n; mkdir ~/idx_$n
setsid ~/sample.sh $HOME/idx_$n/library $HOME/runs/$n.tsv >/dev/null 2>&1 &
SP=$!
LD_LIBRARY_PATH=$HOME/zlib PROBE_DB=$HOME/v44/seforim.db PROBE_DIR=$HOME/idx_$n/library PROBE_MODE=build setsid flutter test test/_probe/probe_8367_test.dart -r expanded > ~/runs/$n.log 2>&1 &
until grep -q 'STAGE IndexBuildStage.merging' ~/runs/$n.log; do sleep 2; done
sleep $s
echo "KILL $(date -u +%T)" >> ~/runs/$n.log
pkill -9 -f flutter_tester; pkill -9 -f 'flutter_tools.snapshot test'
sleep 20; kill $SP
