cd /work/new
export PATH=/opt/f3.50.4/flutter/bin:$PATH LD_LIBRARY_PATH=/work/so
CNT_OUT=/work/out/new.txt CNT_DATA=/work/newdata CNT_LIB=/work/lib CNT_INDEX=/work/newroot CNT_QUERIES="$1" CNT_BUILD=${CNT_BUILD:-0} CNT_ROUNDS=2 CNT_LIMIT_S=150 timeout 3000 flutter test test/zz_local/cnt_probe_test.dart > /work/out/new-run.log 2>&1
echo EXIT=$? >> /work/out/new-run.log
