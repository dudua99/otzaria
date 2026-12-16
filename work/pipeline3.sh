#!/bin/bash
# shared lib7315+lib7317 pipeline (resumable via done.* markers):
# v1 sefaria -> snapshot -> v1 rest -> v2 rest (from snapshot) -> cmp -> compress in place -> producePatchAndVerify
set -o pipefail
W=/home/user/work; cd $W
step(){ echo "##### STEP $1 $(date -u +%FT%TZ)"; echo "$1" > $W/STEP; }
if [ ! -f done.v1sefaria ]; then step v1-sefaria; bash run.sh v1 sefaria || { echo FAIL v1-sefaria; exit 1; }; touch done.v1sefaria; fi
if [ ! -f done.snap ]; then step snapshot; rm -rf snap; mkdir snap; cp -a v1/build snap/build || exit 1; touch done.snap; fi
if [ ! -f done.v1rest ]; then step v1-rest; bash run.sh v1 rest || { echo FAIL v1-rest; exit 1; }; touch done.v1rest; fi
if [ ! -f done.v2rest ]; then step v2-rest; [ -d snap/build ] && { rm -rf v2/build; mv snap/build v2/build || exit 1; }; bash run.sh v2 rest || { echo FAIL v2-rest; exit 1; }; touch done.v2rest; fi
if [ ! -f done.cmp ]; then step cmp; python3 -I $W/cmpdb.py v1/build/seforim.db v2/build/seforim.db $W/cmp_rows.tsv > $W/cmp.log 2>&1; echo "cmp rc=$?"; touch done.cmp; fi
for t in v1 v2; do
  if [ ! -f done.compress.$t ]; then step compress-$t; bash run.sh v1 :generator-common:compressLineContent -PdbPath=$W/$t/build/seforim.db || { echo FAIL compress $t; exit 1; }; touch done.compress.$t; fi
done
step patch; bash run.sh v1 :generator-common:producePatchAndVerify -PprevDb=$W/v1/build/seforim.db -PnewDb=$W/v2/build/seforim.db -Pout=$W/patch.db -PfromVersion=1 -PtoVersion=2 || { echo FAIL patch; exit 1; }
step DONE; echo PIPELINE-DONE
