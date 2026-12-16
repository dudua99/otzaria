#!/bin/bash
W=/home/user/work; L=$W/pipeline.log; log(){ echo "$(date -u +%FT%TZ) $*" >> $L; }
export LANG=C.UTF-8 LC_ALL=C.UTF-8 JAVA_HOME=/home/user/jdk/jdk-25.0.1
cd $W/v1
for v in v1 v2; do log "START compress $v"; ./gradlew :generator-common:compressLineContent -PdbPath=$W/$v/build/seforim.db --no-daemon --stacktrace > $W/log-compress-$v.log 2>&1; log "END compress $v rc=$?"; done
rm -f build/catalog.pb
log "START patch v1-v2"
./gradlew :generator-common:producePatchAndVerify -PprevDb=$W/v1/build/seforim.db -PnewDb=$W/v2/build/seforim.db -Pout=$W/patch-v1-v2.db -PfromVersion=1 -PtoVersion=2 -PmaxDeltaUncompressedRatio=1000 --no-daemon --stacktrace > $W/log-patch-v1-v2.log 2>&1
log "END patch v1-v2 rc=$?"
