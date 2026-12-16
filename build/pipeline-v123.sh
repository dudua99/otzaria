#!/bin/bash
# v1 full -> seed v2,v3 with v1 final buildstate -> v2 full & v3 full (concurrently) -> compress -> patches
W=/home/user/work; L=$W/pipeline.log; S=$W/scripts
log(){ echo "$(date -u +%FT%TZ) $*" >> $L; }
step(){ log "START $*"; $S/run.sh "$@" > $W/log-$1-$2.log 2>&1; rc=$?; log "END $* rc=$rc"; return $rc; }
if [ ! -f $W/v1.done ]; then step v1 full || { log PIPELINE-FAILED v1; exit 1; }; touch $W/v1.done; fi
cp $W/v1/build/seforim.db.buildstate $W/v1-final.buildstate; log "v1 final buildstate $(sha256sum $W/v1-final.buildstate|cut -c1-16)"
for v in v2 v3; do mkdir -p $W/$v/build $W/$v/generator/otzariasqlite/build/acronymizer; touch $W/$v/build/lexical.db; cp $W/v1-final.buildstate $W/$v/build/seforim.db.buildstate; done
cp $W/acr7240.db $W/v2/generator/otzariasqlite/build/acronymizer/acronymizer.db
cp $W/in/acronymizer.db $W/v3/generator/otzariasqlite/build/acronymizer/acronymizer.db
log "seeded v2 v3"
step v2 full & P2=$!
sleep 600; step v3 full & P3=$!
wait $P2; r2=$?; wait $P3; r3=$?
log "v2 rc=$r2 v3 rc=$r3"
log PIPELINE-BUILDS-DONE
