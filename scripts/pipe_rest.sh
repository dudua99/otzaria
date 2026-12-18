#!/bin/bash
# lib7611: after v1 -> full sefariasqlite tests on the fix -> v2 full (seeded v1 FINAL buildstate) -> cmp -> compress both -> patch
set -o pipefail
W=/home/user/work; cd $W
step(){ echo "##### STEP $1 $(date -u +%FT%TZ)"; echo "$1" > $W/STEP; }
while [ ! -f done.v1 ]; do sleep 60; grep -q "FAIL v1" pipe_v1.log && { echo "v1 failed"; exit 1; }; done
export LANG=C.UTF-8 LC_ALL=C.UTF-8 JAVA_HOME=/home/user/jdk/jdk-25.0.1+8
if [ ! -f done.tests ]; then step tests; (cd SL && timeout 5400 ./gradlew :sefariasqlite:jvmTest --no-daemon -Dorg.gradle.jvmargs=-Xmx3g -Pkotlin.compiler.execution.strategy=in-process --max-workers=2 > $W/tests_full.log 2>&1); echo "tests rc=$?"; touch done.tests; fi
if [ ! -f done.v2 ]; then step v2-full; rm -rf v2/build; mkdir -p v2/build; cp v1/build/seforim.db.buildstate v2/build/seforim.db.buildstate || exit 1
  bash run.sh v2 full > v2.log 2>&1 || { echo FAIL v2; exit 1; }; touch done.v2; fi
if [ ! -f done.cmp ]; then step cmp; python3 -I $W/cmpdb.py v1/build/seforim.db v2/build/seforim.db $W/cmp_rows.tsv > $W/cmp.log 2>&1; echo "cmp rc=$?"; touch done.cmp; fi
for t in v1 v2; do
  if [ ! -f done.compress.$t ]; then step compress-$t; bash run.sh v1 :generator-common:compressLineContent -PdbPath=$W/$t/build/seforim.db >> compress.log 2>&1 || { echo FAIL compress $t; exit 1; }; touch done.compress.$t; fi
done
step patch; bash run.sh v1 :generator-common:producePatchAndVerify -PprevDb=$W/v1/build/seforim.db -PnewDb=$W/v2/build/seforim.db -Pout=$W/patch.db -PfromVersion=1 -PtoVersion=2 > patch.log 2>&1 || { echo FAIL patch; exit 1; }
step DONE; echo PIPELINE-DONE
