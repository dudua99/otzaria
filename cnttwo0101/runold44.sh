cd /work/old
export PATH=/opt/f3.47.7/flutter/bin:$PATH
CNT_OUT=/work/out/old44.txt CNT_INDEX=/work/oldidx44 CNT_QUERIES="$1" CNT_ROUNDS=${CNT_ROUNDS:-2} CNT_LIMIT_S=150 timeout 3000 flutter test test/zz_local/cnt_probe_test.dart > /work/out/old44-run.log 2>&1
echo EXIT=$? >> /work/out/old44-run.log
