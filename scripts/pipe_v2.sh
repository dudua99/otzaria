#!/bin/bash
# lib7617: after v1 -> tests on fix branch -> test commits fail before fix -> v2 full (seeded v1 FINAL buildstate) -> cmp -> compress -> patch
set -o pipefail
W=/home/user/work; cd $W
export LANG=C.UTF-8 LC_ALL=C.UTF-8 JAVA_HOME=/home/user/jdk/jdk-25.0.1+8
step(){ echo "##### STEP $1 $(date -u +%FT%TZ)"; echo "$1" > $W/STEP; }
while [ ! -f done.v1 ]; do grep -q "FAILED" v1.log && { echo "v1 failed"; exit 1; }; sleep 60; done
G=(-Dorg.gradle.jvmargs=-Xmx4g -Pkotlin.compiler.execution.strategy=in-process --no-daemon --max-workers=2 -x :otzariasqlite:downloadAcronymizer)
if [ ! -f done.tests ]; then step tests
  (cd v2 && ./gradlew :sefariasqlite:jvmTest "${G[@]}" --continue) > tests.log 2>&1; echo "tests rc=$?"
  python3 -I scripts/count.py v2/generator/sefariasqlite/build/test-results/jvmTest | tee tests.count
  grep -q "failed=0 errors=0" tests.count || { echo FAIL tests; exit 1; }
  touch done.tests; fi
if [ ! -f done.tbf ]; then step test-before-fix
  for c in 82d439f4 f143dc20 436d328e; do
    rm -rf tbf; git -C sl worktree add -q --detach ../tbf $c && (cd tbf && git apply ../scripts/local_workarounds.diff && mkdir -p core/src/commonMain/kotlin/androidx/compose/runtime && echo 'package androidx.compose.runtime; annotation class Stable' > core/src/commonMain/kotlin/androidx/compose/runtime/Stable.kt && ./gradlew :sefariasqlite:compileTestKotlinJvm "${G[@]}") > tbf_$c.log 2>&1; echo "tbf $c rc=$?"
    grep -m5 "^e: " tbf_$c.log
    git -C sl worktree remove --force ../tbf
  done; touch done.tbf; fi
if [ ! -f done.v2 ]; then step v2-staged
  bash stage_v2.sh >> $W/v2.full.log 2>&1 || { echo FAIL v2; exit 1; }; touch done.v2; fi
echo V2-READY-FOR-CMP; exec bash /home/user/work/pipe_post.sh
if [ ! -f done.cmp ]; then step cmp; python3 -I $W/cmpdb.py v1/build/seforim.db v2/build/seforim.db $W/cmp_rows.tsv > $W/cmp.log 2>&1; echo "cmp rc=$?"; touch done.cmp; fi
if [ ! -f done.ana ]; then step ana; mkdir -p $W/out; python3 -I $W/ana/ana7617.py v1/build/seforim.db v2/build/seforim.db $W/ana/sim.tsv $W/v2.full.log $W/out > $W/ana.log 2>&1; echo "ana rc=$?"; touch done.ana; fi
for t in v1 v2; do
  if [ ! -f done.compress.$t ]; then step compress-$t; bash run.sh v1 :generator-common:compressLineContent -PdbPath=$W/$t/build/seforim.db || { echo FAIL compress $t; exit 1; }; touch done.compress.$t; fi
done
step patch; bash run.sh v1 :generator-common:producePatchAndVerify -PprevDb=$W/v1/build/seforim.db -PnewDb=$W/v2/build/seforim.db -Pout=$W/patch.db -PfromVersion=1 -PtoVersion=2 || { echo FAIL patch; exit 1; }
step DONE; echo PIPELINE-DONE
