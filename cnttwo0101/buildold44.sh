cd /work/old
export PATH=/opt/f3.47.7/flutter/bin:$PATH LD_LIBRARY_PATH=/work/so
date -u +%T > /work/out/oldbuild44.log
timeout 3600 flutter test test/zz_local/old_build_index44_test.dart >> /work/out/oldbuild44.log 2>&1
echo EXIT=$? >> /work/out/oldbuild44.log; date -u +%T >> /work/out/oldbuild44.log
