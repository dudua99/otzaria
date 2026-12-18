#!/bin/bash
# Resumable v2 build: one gradle task at a time, checkpoint v2/build after long tasks.
set -o pipefail
W=/home/user/work; cd $W
TASKS=(:packaging:writeReleaseInfo :sefariasqlite:generateSefariaSqlite :sefariasqlite:renameCategories :otzariasqlite:appendOtzariaLines :otzariasqlite:appendOtzariaLinks :otzariasqlite:generateHavroutaLinks :sefariasqlite:seedGenerations :sefariasqlite:seedAllMetadata :sefariasqlite:seedBookNotices :generator-common:buildDibburAnchors :generator-common:buildCommentarySideAnchors :generator-common:buildLineNoteIndex :sefariasqlite:synthesizeSeifimAltToc :sefariasqlite:synthesizeSimanNamesAltToc :sefariasqlite:inheritChaptersAltToc :sefariasqlite:buildInlineMarkerAltToc :sefariasqlite:buildGemaraDafAltToc :sefariasqlite:buildTiferetYisraelAltToc :generator-common:buildLineRefIndex :generator-common:buildLineDhIndex :sefariasqlite:buildLineDivineNameIndex :generator-common:splitLineContent :generator-common:stampSchemaVersion :generator-common:analyzeSeforimDb)
S=$W/v2stage; mkdir -p $S
ckpt(){ echo "ckpt after $1 $(date -u +%T)"; rm -f $S/ckpt.ok; rm -rf $W/v2ckpt; cp -a $W/v2/build $W/v2ckpt && echo "$1" > $S/ckpt.ok; echo "ckpt done $(date -u +%T)"; }
if [ ! -f $S/started ]; then rm -rf v2/build v2ckpt; mkdir -p v2/build; cp v1/build/seforim.db.buildstate v2/build/seforim.db.buildstate || exit 1; ckpt START; touch $S/started; fi
if [ -f $S/running ]; then
  echo "killed during $(cat $S/running): restoring checkpoint $(cat $S/ckpt.ok)"
  [ -f $S/ckpt.ok ] || { echo "no valid checkpoint"; exit 1; }
  rm -rf v2/build && cp -a v2ckpt v2/build || exit 1
  # tasks done after the checkpoint must be redone
  for t in "${TASKS[@]}"; do [ -f "$S/done$t" ] && [ "$S/done$t" -nt $S/ckpt.ok ] && rm -f "$S/done$t"; done
  rm -f $S/running
fi
for t in "${TASKS[@]}"; do
  [ -f "$S/done$t" ] && continue
  X=(); for o in "${TASKS[@]}"; do [ "$o" != "$t" ] && X+=(-x "$o"); done
  echo "$t" > $S/running; st=$(date +%s)
  bash run.sh v2 "$t" "${X[@]}" || { echo "FAIL $t"; exit 1; }
  touch "$S/done$t"; rm -f $S/running
  dur=$(( $(date +%s) - st )); echo "TASK $t ${dur}s"
  [ $dur -ge 240 ] && ckpt "$t"
done
rm -rf v2ckpt; echo V2-STAGED-DONE
