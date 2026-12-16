#!/bin/bash
# waits for v1 (run.sh v1 full) to finish, then serial: seed v2,v3 with v1 FINAL buildstate -> v2 full -> v3 full
W=/home/user/work; L=$W/pipeline.log; S=$W/scripts
log(){ echo "$(date -u +%FT%TZ) $*" >> $L; }
step(){ log "START $*"; $S/run.sh "$@" > $W/log-$1-$2.log 2>&1; rc=$?; log "END $* rc=$rc"; return $rc; }
while pgrep -f "run.sh v1 full" >/dev/null; do sleep 30; done
grep -q "=== v1 full end rc=0" $W/log-v1-full.log || { log "PIPELINE-FAILED v1 (see log-v1-full.log)"; exit 1; }
log "END v1 full rc=0"; touch $W/v1.done
cp $W/v1/build/seforim.db.buildstate $W/v1-final.buildstate; log "v1 final buildstate $(sha256sum $W/v1-final.buildstate|cut -c1-16)"
for v in v2 v3; do mkdir -p $W/$v/build $W/$v/generator/otzariasqlite/build/acronymizer; touch $W/$v/build/lexical.db; cp $W/v1-final.buildstate $W/$v/build/seforim.db.buildstate; done
cp $W/acr7240.db $W/v2/generator/otzariasqlite/build/acronymizer/acronymizer.db
cp $W/in/acronymizer.db $W/v3/generator/otzariasqlite/build/acronymizer/acronymizer.db
log "seeded v2 v3"
step v2 full; log "v2 rc=$?"
touch $W/v2.finished
log V2-BUILD-DONE
