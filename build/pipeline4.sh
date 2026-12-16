#!/bin/bash
# v3 = beabce5f + fix-7556-general (option ב), seeded with v1 FINAL buildstate; frees sefaria-extract after the Sefaria phase (disk)
W=/home/user/work; L=$W/pipeline.log; S=$W/scripts
log(){ echo "$(date -u +%FT%TZ) $*" >> $L; }
mkdir -p $W/v3/build $W/v3/generator/otzariasqlite/build/acronymizer; touch $W/v3/build/lexical.db
cp $W/v1/build/seforim.db.buildstate $W/v3/build/seforim.db.buildstate
cp $W/in/acronymizer.db $W/v3/generator/otzariasqlite/build/acronymizer/acronymizer.db
log "v3 seeded with v1 final buildstate $(sha256sum $W/v3/build/seforim.db.buildstate|cut -c1-16)"
( while sleep 60; do
    if grep -q "Task :sefariasqlite:" <(grep "^> Task" $W/log-v3-full.log | grep -v generateSefariaSqlite | grep sefariasqlite) 2>/dev/null || grep -q "Task :otzariasqlite" $W/log-v3-full.log 2>/dev/null; then
      if grep -q "Task :otzariasqlite" $W/log-v3-full.log; then rm -rf $W/in/sefaria-extract; log "sefaria-extract removed (v3 past Sefaria phase)"; break; fi
    fi
    pgrep -f "run.sh v3 full" >/dev/null || break
  done ) &
log "START v3 full"; $S/run.sh v3 full > $W/log-v3-full.log 2>&1; rc=$?; log "END v3 full rc=$rc"
