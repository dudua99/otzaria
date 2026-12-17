#!/bin/bash
W=/home/user/work; L=$W/pipeline.log; log(){ echo "$(date -u +%FT%TZ) $*" >> $L; }
export LANG=C.UTF-8 LC_ALL=C.UTF-8 JAVA_HOME=/home/user/jdk/jdk-25.0.1
cd $W/v1
log "START compress v3"; ./gradlew :generator-common:compressLineContent -PdbPath=$W/v3/build/seforim.db --no-daemon --stacktrace > $W/log-compress-v3.log 2>&1; log "END compress v3 rc=$?"
rm -f build/catalog.pb
log "START patch v1-v3"
./gradlew :generator-common:producePatchAndVerify -PprevDb=$W/v1/build/seforim.db -PnewDb=$W/v3/build/seforim.db -Pout=$W/patch-v1-v3.db -PfromVersion=1 -PtoVersion=2 -PmaxDeltaUncompressedRatio=1000 --no-daemon --stacktrace > $W/log-patch-v1-v3.log 2>&1
log "END patch v1-v3 rc=$?"
