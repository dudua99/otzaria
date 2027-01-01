cd /work/old
export PATH=/opt/f3.47.7/flutter/bin:$PATH LD_LIBRARY_PATH=/work/so
date -u +%T > /work/out/oldbuild.log
timeout 3600 flutter test test/zz_local/old_build_index_test.dart >> /work/out/oldbuild.log 2>&1
echo EXIT=$? >> /work/out/oldbuild.log; date -u +%T >> /work/out/oldbuild.log
