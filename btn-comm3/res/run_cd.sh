#!/bin/bash
# btn-comm3 C (reader2 vs its base b872addec) + D (instrumented columns view).
source /opt/otzaria-probe-env.sh
export PATH=/opt/flutter/bin:$PATH
cd /tmp/w/probeC
C=(tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/comm3_c_test.dart --data real --warm 3 --library-cache /tmp/w/lib --cpu normal --runs 5 --count-builds)
"${C[@]}" --out /tmp/w/res/c-base.tsv > /tmp/w/res/c-base.log 2>&1
git checkout defe20601 -- lib
"${C[@]}" --out /tmp/w/res/c-r2.tsv > /tmp/w/res/c-r2.log 2>&1
git checkout b872addec -- lib
python3 /tmp/w/tools/instrument_d.py /tmp/w/probeC > /tmp/w/res/d-instr.log 2>&1
rm -f /tmp/w/dpass.log
tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/commentary_test.dart --data real --warm 2 --library-cache /tmp/w/lib --cpu normal --runs 1 --count-builds --only 'columns view' --out /tmp/w/res/d.tsv > /tmp/w/res/d.log 2>&1
cp /tmp/w/dpass.log /tmp/w/res/dpass.log
git checkout b872addec -- lib
echo CDDONE > /tmp/w/res/CDDONE
