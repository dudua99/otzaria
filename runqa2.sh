#!/bin/bash
export PATH=/opt/flutter/bin:$PATH
cd /home/user/otzaria
T="flutter test test/perf/qa7783_test.dart -r expanded"
for c in 12 34; do
  rm -rf /opt/dl/q2_$c && cp -al /opt/dl/q_b${c}_keep /opt/dl/q2_$c
  IDX=/opt/dl/q2_$c MODE=opt SEARCH=1 taskset -c 0,1 $T > /opt/dl/qa-opt2core$c.log 2>&1
done
# kill during optimize
rm -rf /opt/dl/qk && cp -al /opt/dl/q_b34_keep /opt/dl/qk; rm -f /opt/dl/qk.started
IDX=/opt/dl/qk MODE=optkill $T > /opt/dl/qa-kill.log 2>&1 &
while [ ! -f /opt/dl/qk.started ]; do sleep 0.5; done
sleep 8
pkill -9 -f flutter_tester; pkill -9 -f 'flutter_tools.snapshot test'
sleep 3
python3 -c "import json;m=json.load(open('/opt/dl/qk/meta.json'));print('AFTERKILL segs',len(m['segments']))" >> /opt/dl/qa-kill.log
du -sk /opt/dl/qk >> /opt/dl/qa-kill.log
IDX=/opt/dl/qk MODE=opt $T > /opt/dl/qa-kill-reopen.log 2>&1
echo ALLDONE > /opt/dl/runqa2.done
