#!/bin/bash
# run 2: v2 = full generateSeforimDb (Sefaria phase + rest) seeded with v1's FINAL buildstate (as delta-real-diff-test.yml),
# then compress v2, producePatchAndVerify (v1 already compressed), then cmpdb.
set -o pipefail
W=/home/user/work; cd $W
step(){ echo "##### STEP $1 $(date -u +%FT%TZ)"; echo "$1" > $W/STEP; }
step wait-sefaria-extract; while ! grep -q SEF-DONE dl_sef.log; do sleep 30; pgrep -f dl_sef.sh >/dev/null || grep -q SEF-DONE dl_sef.log || { echo FAIL dl_sef; exit 1; }; done
if [ ! -f done.v2full ]; then step v2-full; bash run.sh v2 full || { echo FAIL v2-full; exit 1; }; touch done.v2full; fi
if [ ! -f done.compress.v2 ]; then step compress-v2; bash run.sh v1 :generator-common:compressLineContent -PdbPath=$W/v2/build/seforim.db || { echo FAIL compress v2; exit 1; }; touch done.compress.v2; fi
if [ ! -f done.patch ]; then step patch; rm -f $W/patch.db $W/patch.db.tmp; bash run.sh v1 :generator-common:producePatchAndVerify -PprevDb=$W/v1/build/seforim.db -PnewDb=$W/v2/build/seforim.db -Pout=$W/patch.db -PfromVersion=1 -PtoVersion=2 || { echo FAIL patch; exit 1; }; touch done.patch; fi
if [ ! -f done.cmp ]; then step cmp; python3 -I $W/cmpdb.py v1/build/seforim.db v2/build/seforim.db $W/cmp_rows.tsv > $W/cmp.log 2>&1; echo "cmp rc=$?"; touch done.cmp; fi
step DONE; echo PIPELINE-DONE
