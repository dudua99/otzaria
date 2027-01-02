cd /work/new
export PATH=/opt/f3.50.4/flutter/bin:$PATH LD_LIBRARY_PATH=/work/so
CNT_OUT=/work/out/new44.txt CNT_DATA=/work/newdata44 CNT_LIB=/work/lib44 CNT_INDEX=/work/newroot44 CNT_QUERIES="$1" CNT_BUILD=${CNT_BUILD:-0} CNT_RESTART_MS=${CNT_RESTART_MS:-0} CNT_BG=${CNT_BG:-} CNT_BG_DIR=/work/bgidx CNT_BG_ORDER=/work/order44.txt CNT_ROUNDS=${CNT_ROUNDS:-2} CNT_LIMIT_S=150 timeout 3000 flutter test test/zz_local/cnt_probe_test.dart > /work/out/new44-run.log 2>&1
echo EXIT=$? >> /work/out/new44-run.log
