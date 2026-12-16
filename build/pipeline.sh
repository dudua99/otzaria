#!/bin/bash
# full serial pipeline: v1 sefaria, v1 rest, seed v2 with v1 final buildstate, v2 sefaria, v2 rest, delta
W=/home/user/work; L=$W/pipeline.log; S=$W/scripts
log(){ echo "$(date -u +%FT%TZ) $*" >> $L; }
step(){ log "START $*"; $S/run.sh "$@" > $W/log-$1-$2.log 2>&1; rc=$?; log "END $* rc=$rc"; [ $rc -eq 0 ] || { log PIPELINE-FAILED; exit 1; }; }
step v1 sefaria
python3 -I $S/dump48.py $W/v1/build/seforim.db $S/books48.tsv $W/v1-sefaria48.tsv >> $L 2>&1; log "dump v1 sefaria48 rc=$?"
step v1 rest
cp $W/v1/build/seforim.db.buildstate $W/v1-final.buildstate.bak 2>/dev/null
mkdir -p $W/v2/build $W/v2/generator/otzariasqlite/build/acronymizer
cp $W/in/acronymizer.db $W/v2/generator/otzariasqlite/build/acronymizer/; touch $W/v2/build/lexical.db
cp $W/v1/build/seforim.db.buildstate $W/v2/build/seforim.db.buildstate; log "v2 seeded with v1 final buildstate $(sha256sum $W/v2/build/seforim.db.buildstate | cut -c1-16)"
rm -f $W/v1-final.buildstate.bak
step v2 sefaria
python3 -I $S/dump48.py $W/v2/build/seforim.db $S/books48.tsv $W/v2-sefaria48.tsv >> $L 2>&1; log "dump v2 sefaria48 rc=$?"
step v2 rest
log "START delta"
cd $W/v1 && LANG=C.UTF-8 LC_ALL=C.UTF-8 JAVA_HOME=/home/user/jdk/jdk-25.0.1 ./gradlew :generator-common:producePatchAndVerify -PprevDb=$W/v1/build/seforim.db -PnewDb=$W/v2/build/seforim.db -Pout=$W/patch-v1-v2.db --no-daemon --stacktrace > $W/log-delta.log 2>&1
log "END delta rc=$?"
log PIPELINE-DONE
