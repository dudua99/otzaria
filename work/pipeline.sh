#!/bin/bash
# lib7315 pipeline: v1 sefaria -> snapshot -> v1 rest -> (wait v2.ready) v2 rest from snapshot -> cmp -> compress -> patch
set -o pipefail
W=/home/user/work; cd $W
step(){ echo "##### STEP $1 $(date -u +%FT%TZ)"; echo "$1" > $W/STEP; }
if [ ! -f $W/done.v1sefaria ]; then step v1-sefaria; bash run.sh v1 sefaria || { echo FAIL v1-sefaria; exit 1; }; touch done.v1sefaria; fi
if [ ! -f $W/done.snap ]; then step snapshot; rm -rf snap; mkdir snap; cp -a v1/build snap/build || exit 1; touch done.snap; fi
if [ ! -f $W/done.v1rest ]; then step v1-rest; bash run.sh v1 rest || { echo FAIL v1-rest; exit 1; }; touch done.v1rest; fi
step wait-v2; while [ ! -f $W/v2.ready ]; do sleep 60; done
if [ ! -f $W/done.v2rest ]; then step v2-rest; rm -rf v2/build; mv snap/build v2/build || exit 1; bash run.sh v2 rest || { echo FAIL v2-rest; exit 1; }; touch done.v2rest; fi
step cmp; python3 -I $W/cmpdb.py v1/build/seforim.db v2/build/seforim.db $W/cmp_rows.tsv > $W/cmp.log 2>&1 || echo "cmp rc=$?"
for t in v1 v2; do step compress-$t; cp v$([ $t = v1 ] && echo 1 || echo 2)/build/seforim.db $W/$t.db && bash run.sh v1 :generator-common:compressLineContent -PdbPath=$W/$t.db || { echo FAIL compress $t; exit 1; }; done
step patch; bash run.sh v1 :generator-common:producePatchAndVerify -PprevDb=$W/v1.db -PnewDb=$W/v2.db -Pout=$W/patch.db -PfromVersion=1 -PtoVersion=2 || { echo FAIL patch; exit 1; }
step DONE; echo PIPELINE-DONE
