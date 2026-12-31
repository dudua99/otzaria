#!/usr/bin/env bash
# engcheck108 on Windows: index with orphans by v0.3.5 (release dll), then rows 2-4 by native-6ff4dc32 (release dll)
set -u
WS=$(pwd)
W=/d/w; mkdir -p $W/out; OUT=$W/out/log.txt
log(){ echo "$@" | tee -a $OUT; }
cd $W
curl -sSfL -o dart.zip https://storage.googleapis.com/dart-archive/channels/stable/release/latest/sdk/dartsdk-windows-x64-release.zip 2>&1 | tee -a $OUT
(unzip -q dart.zip || 7z x -y dart.zip > /dev/null) 2>&1 | tee -a $OUT; ls $W/dart-sdk/bin | head -3 | tee -a $OUT
export PATH=$W/dart-sdk/bin:$PATH
dart --version 2>&1 | tee -a $OUT
mkdir -p d035 d6ff
curl -sSfL -o d035/seforim_search_native.dll https://github.com/Otzaria/SeforimSearchEngine/releases/download/v0.3.5/seforim_search_native-windows-x64.dll
T=native-6ff4dc320e2b6b4503ffd9c23c5fc8d256f3e810
for f in seforim_search_native.dll vcruntime140.dll vcruntime140_1.dll msvcp140.dll vcomp140.dll; do curl -sSfL -o d6ff/$f https://github.com/Otzaria/SeforimSearchEngine/releases/download/$T/$f; done
for f in vcruntime140.dll vcruntime140_1.dll msvcp140.dll vcomp140.dll; do cp d6ff/$f d035/; done
sha256sum d035/seforim_search_native.dll d6ff/seforim_search_native.dll | tee -a $OUT
# the Dart package folders (otzaria/) of v0.3.5 and 6ff4dc32, from git archive of SeforimSearchEngine
cp -r $WS/pkg/e035 $WS/pkg/e6ff $W/ 2>&1 | tee -a $OUT
ls $W/e035/otzaria/demo/bin $W/e6ff/otzaria/demo/bin 2>&1 | tee -a $OUT
for d in 035 6ff; do
  demo=$W/e$d/otzaria/demo
  cp $WS/s/*.dart $demo/bin/
  sed -i "s#      source: cargo#      source: file\n      path: D:/w/d$d/seforim_search_native.dll#" $demo/pubspec.yaml
  (cd $demo && dart pub get > $W/out/pubget-$d.txt 2>&1) || { log "pub get $d failed"; tail -n 20 $W/out/pubget-$d.txt | tee -a $OUT; }
done
gunzip -c $WS/s/pages10000.jsonl.gz > $W/pages10000.jsonl
N035=D:/w/d035/seforim_search_native.dll; N6=D:/w/d6ff/seforim_search_native.dll
log "## row 1: v0.3.5, one process per re-index round, FLUSH_MB=4"
cd $W/e035/otzaria/demo
for r in $(seq 1 ${ROUNDS:-25}); do
  STAMP=$((r*100)) FINAL_WAIT=3 dart run bin/mk108.dart D:/w/pages10000.jsonl D:/w/r2 $N035 1 2>&1 | sed "s/^/P$r /" | tee -a $OUT
done
sleep 15
for x in s ss w m f; do cp -rp $W/r2 $W/r2$x; done
cd $W/e6ff/otzaria/demo
log "## row 4: search only (openReadOnly), 6ff"; dart run bin/rows108.dart search D:/w/r2s/user $N6 2>&1 | tee -a $OUT
log "## row 4b: search only (openSharedReadOnly), 6ff"; dart run bin/rows108.dart searchShared D:/w/r2ss/user $N6 2>&1 | tee -a $OUT
log "## row 3: writer opened, no merge, 6ff"; dart run bin/rows108.dart writer D:/w/r2w/user $N6 2>&1 | tee -a $OUT
log "## row 2: UserIndex.open + update(merge: true), 6ff"; dart run bin/rows108.dart merge D:/w/r2m/user $N6 D:/w/r2m/library 2>&1 | tee -a $OUT
log "## 10 s rule: every segment file touched now, writer; then 11 s later again"
find $W/r2f/user -name '????????????????????????????????.*' -exec touch {} +
dart run bin/rows108.dart writer D:/w/r2f/user $N6 2>&1 | tee -a $OUT; sleep 11; dart run bin/rows108.dart writer D:/w/r2f/user $N6 2>&1 | tee -a $OUT
log "## clean index (6ff, one round, no reopen while merges run) + queries"
STAMP=100 FINAL_WAIT=12 dart run bin/mk108.dart D:/w/pages10000.jsonl D:/w/c1 $N6 1 clean 2>&1 | tee -a $OUT
dart run bin/rows108.dart merge D:/w/c1/user $N6 D:/w/c1/library 2>&1 | tee -a $OUT
for x in c1 r2m r2w; do dart run bin/rows108.dart query D:/w/$x/user $N6 2>&1 | grep '^Q\|lines' | sed -E 's/ hash=.*//' > $W/out/q_$x.txt; done
for x in r2m r2w; do if diff -q $W/out/q_c1.txt $W/out/q_$x.txt >/dev/null; then log "QUERIES $x vs clean: IDENTICAL ($(wc -l < $W/out/q_c1.txt) lines)"; else log "QUERIES $x vs clean: DIFF"; diff $W/out/q_c1.txt $W/out/q_$x.txt | head -20 | tee -a $OUT; fi; done
log "DONE"
