#!/bin/bash
export PATH=/opt/fl/flutter/bin:$PATH
source /opt/otzaria-probe-env.sh
while [ ! -f /home/user/w/res/ra.done ]; do sleep 10; done
cd /home/user/w/br && tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/readera_test.dart --cpu normal --runs 3 --warm 3 --count-builds --only 'line click,select drag' --no-build --out /home/user/w/res/ra-after-normal.tsv > /home/user/w/res/ra-after-normal.log 2>&1
echo ALLDONE > /home/user/w/res/ra2.done
