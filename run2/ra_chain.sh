#!/bin/bash
export PATH=/opt/fl/flutter/bin:$PATH
source /opt/otzaria-probe-env.sh
S=integration_test/action_probe/readera_test.dart
R=/home/user/w/res
/home/user/w/build.sh /home/user/w/dev $S > /home/user/w/logs/ra-build-dev.log 2>&1 &
/home/user/w/build.sh /home/user/w/br $S > /home/user/w/logs/ra-build-br.log 2>&1 &
wait
cd /home/user/w/dev && tool/perf_probe/run_action_probe.sh --scenario $S --cpu normal --runs 5 --warm 3 --count-builds --only 'line click,select drag' --no-build --out $R/ra-before-normal.tsv > $R/ra-before-normal.log 2>&1; echo "EXIT $?" >> $R/ra-before-normal.log
cd /home/user/w/dev && tool/perf_probe/run_action_probe.sh --scenario $S --cpu weak --runs 3 --warm 3 --only 'line click,select drag' --no-build --out $R/ra-before-weak.tsv > $R/ra-before-weak.log 2>&1; echo "EXIT $?" >> $R/ra-before-weak.log
cd /home/user/w/br && tool/perf_probe/run_action_probe.sh --scenario $S --cpu weak --runs 3 --warm 3 --only 'line click,select drag' --no-build --out $R/ra-after-weak.tsv > $R/ra-after-weak.log 2>&1; echo "EXIT $?" >> $R/ra-after-weak.log
echo ALLDONE > $R/ra.done
