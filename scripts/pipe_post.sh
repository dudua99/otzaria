#!/bin/bash
set -o pipefail
W=/home/user/work; cd $W
step(){ echo "##### STEP $1 $(date -u +%FT%TZ)"; echo "$1" > $W/STEP; }
[ -f done.v2 ] || { echo "v2 not done"; exit 1; }
if [ ! -f done.compress.v2 ]; then step compress-v2;
  bash run.sh v1 :generator-common:compressLineContent -PdbPath=$W/v2/build/seforim.db || { echo FAIL compress v2; exit 1; }; touch done.compress.v2; fi
if [ ! -f done.cmp ]; then step cmp; python3 -I $W/cmpdb.py v1/build/seforim.db v2/build/seforim.db $W/cmp_rows.tsv > $W/cmp.log 2>&1; echo "cmp rc=$?"; touch done.cmp; fi
if [ ! -f done.ana ]; then step ana; mkdir -p $W/out; python3 $W/ana/ana7617.py v1/build/seforim.db v2/build/seforim.db $W/ana/sim.tsv $W/v2.full.log $W/out > $W/ana.log 2>&1; echo "ana rc=$?"; touch done.ana; fi
if [ ! -f done.patch ]; then step patch; rm -f patch.db patch.db.zst patch.db.zst.manifest.json
  bash run.sh v1 :generator-common:producePatchAndVerify -PprevDb=$W/v1/build/seforim.db -PnewDb=$W/v2/build/seforim.db -Pout=$W/patch.db -PfromVersion=1 -PtoVersion=2 > $W/patch.log 2>&1 || { echo FAIL patch; exit 1; }; touch done.patch; fi
step DONE; echo POST-DONE
