#!/bin/bash
export PATH=/opt/flutter/bin:$PATH
cd /home/user/otzaria
T="flutter test test/perf/qa7783_test.dart -r expanded"
rm -rf /opt/dl/q_nopt && cp -al /opt/dl/idx/index /opt/dl/q_nopt
IDX=/opt/dl/q_nopt MODE=daily DAYS=30 NOOPT=1 $T > /opt/dl/qa-daily-noopt.log 2>&1
for c in 1 4 12 34; do
  rm -rf /opt/dl/q_b$c && cp -al /opt/dl/idx/index /opt/dl/q_b$c
  IDX=/opt/dl/q_b$c MODE=build BATCH=100 COMMITS=$c $T > /opt/dl/qa-build$c.log 2>&1
  # keep a pristine copy for the 2-core run and kill test
  rm -rf /opt/dl/q_b${c}_keep && cp -al /opt/dl/q_b$c /opt/dl/q_b${c}_keep
  IDX=/opt/dl/q_b$c MODE=opt SEARCH=1 $T > /opt/dl/qa-opt$c.log 2>&1
done
echo ALLDONE > /opt/dl/runqa.done
