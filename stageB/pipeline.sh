#!/bin/bash
# Full v1/v2 build + delta, following SeforimLibrary .github/workflows/delta-real-diff-test.yml
set -uo pipefail
export LANG=C.UTF-8 LC_ALL=C.UTF-8 JAVA_HOME=/home/user/jdk/jdk-25.0.5.1
cd /home/user/work/sl
IN=/home/user/work/in
FORDB_SHA=50e77d9bf9c7f0b3e08ab17f957f99bd73a642c178896be59f2f358d2d183524
COMMON=(-PexportDir=$IN/sefaria-extract -PforDbArchive=$IN/fordb_latest.zip -PforDbSha256=$FORDB_SHA
 -PimageCacheDir=/home/user/.cache/seforimlibrary/textimages -PinMemoryDb=false
 -x :otzariasqlite:downloadAcronymizer -x :packaging:downloadLexicalDb --no-daemon --stacktrace --console=plain --max-workers=2)
mkdir -p /home/user/.cache/seforimlibrary/textimages generator/otzariasqlite/build/acronymizer build
cp -n $IN/acr/acronymizer.db generator/otzariasqlite/build/acronymizer/acronymizer.db
step(){ local name=$1; shift; local s=$(date +%s); echo "=== $name start $(date -u +%FT%TZ)"
  "$@" 2>&1 | while IFS= read -r l; do printf '%s %s\n' "$(date -u +%H:%M:%S)" "$l"; done; local rc=${PIPESTATUS[0]}
  echo "=== $name end rc=$rc $(date -u +%FT%TZ) dur=$(( ($(date +%s)-s)/60 ))min"; return $rc; }
STAGE=${1:-all}
if [[ $STAGE == all || $STAGE == v1 ]]; then
  [ -f build/lexical.db ] || : > build/lexical.db
  step v1 ./gradlew generateSeforimDb -PdbVersion=1 -PsourceDir=$IN/otz-extract "${COMMON[@]}" || exit 1
  V=$(sqlite3 build/seforim.db "SELECT value FROM schema_meta WHERE key='db_version'"); echo "v1 db_version=$V"; [ "$V" = 1 ] || exit 1
  mv build/seforim.db build/seforim.db.v1; mv build/seforim.db.buildstate build/seforim.db.buildstate.v1
  rm -f build/lexical.db build/release_info.txt; ls -la build/; df -h /
fi
if [[ $STAGE == all || $STAGE == v2 ]]; then
  cp build/seforim.db.buildstate.v1 build/seforim.db.buildstate
  [ -f build/lexical.db ] || : > build/lexical.db
  step v2 ./gradlew generateSeforimDb -PdbVersion=2 -PtoVersion=2 -PsourceDir=$IN/otz-extract-v2 "${COMMON[@]}" || exit 1
  V=$(sqlite3 build/seforim.db "SELECT value FROM schema_meta WHERE key='db_version'"); echo "v2 db_version=$V"; [ "$V" = 2 ] || exit 1
fi
if [[ $STAGE == all || $STAGE == patch ]]; then
  for db in build/seforim.db.v1 build/seforim.db; do
    step "compress $db" ./gradlew :generator-common:compressLineContent -PdbPath=$PWD/$db --no-daemon --stacktrace --console=plain || exit 1
  done
  for db in build/seforim.db.v1 build/seforim.db; do sqlite3 $db "SELECT COUNT(*), (SELECT id FROM zstd_dict) FROM line_content"; done
  rm -f build/catalog.pb
  step patch ./gradlew :generator-common:producePatchAndVerify -PprevDb=$PWD/build/seforim.db.v1 -PnewDb=$PWD/build/seforim.db \
    -Pout=$PWD/build/patch-v1-v2.db -PfromVersion=1 -PtoVersion=2 -PmaxDeltaUncompressedRatio=1000 --no-daemon --stacktrace --console=plain || exit 1
fi
echo PIPELINE_DONE
