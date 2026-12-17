#!/bin/bash
# lib7315r pipeline: v1 full (seeded v43 buildstate) -> v2 full (seeded v1 final buildstate) -> cmp -> compress -> patch
set -o pipefail
W=/home/user/work; cd $W
step(){ echo "##### STEP $1 $(date -u +%FT%TZ)"; echo "$1" > $W/STEP; }
while ! grep -q EXTRACT-DONE extract.log; do sleep 30; done
grep -q ALL-DONE dl.log || { echo FAIL download; exit 1; }
rm -f in/sefaria-archive.tar.zst in/otzaria_latest.zip
for t in v1 v2; do mkdir -p $t/generator/otzariasqlite/build/acronymizer; cp in/acronymizer.db $t/generator/otzariasqlite/build/acronymizer/acronymizer.db || exit 1; done
if [ ! -f done.v1 ]; then step v1-full; rm -rf v1/build; mkdir -p v1/build; zstd -dq in/seed.buildstate.zst -o v1/build/seforim.db.buildstate || exit 1
  bash run.sh v1 full || { echo FAIL v1; exit 1; }; touch done.v1; fi
if [ ! -f done.v2 ]; then step v2-full; rm -rf v2/build; mkdir -p v2/build; cp v1/build/seforim.db.buildstate v2/build/seforim.db.buildstate || exit 1
  bash run.sh v2 full || { echo FAIL v2; exit 1; }; touch done.v2; fi
if [ ! -f done.cmp ]; then step cmp; python3 -I $W/cmpdb.py v1/build/seforim.db v2/build/seforim.db $W/cmp_rows.tsv > $W/cmp.log 2>&1; echo "cmp rc=$?"; touch done.cmp; fi
for t in v1 v2; do
  if [ ! -f done.compress.$t ]; then step compress-$t; bash run.sh v1 :generator-common:compressLineContent -PdbPath=$W/$t/build/seforim.db || { echo FAIL compress $t; exit 1; }; touch done.compress.$t; fi
done
step patch; bash run.sh v1 :generator-common:producePatchAndVerify -PprevDb=$W/v1/build/seforim.db -PnewDb=$W/v2/build/seforim.db -Pout=$W/patch.db -PfromVersion=1 -PtoVersion=2 || { echo FAIL patch; exit 1; }
step DONE; echo PIPELINE-DONE
