#!/bin/bash
# usage: run.sh <tree> <phase: sefaria|rest|compress> [extra gradle args]
set -o pipefail
T=$1; P=$2; shift 2
export LANG=C.UTF-8 LC_ALL=C.UTF-8 JAVA_HOME=/home/user/jdk/jdk-25.0.5.1
cd /home/user/work/$T
IN=/home/user/work/in
COMMON=(-PexportDir=$IN/sefaria-extract -PsourceDir=$IN/otz-extract -PreleaseName=v42-local -PdbVersion=42
 -PinMemoryDb=false -PlinkerSidecar=$PWD/build/linker_sidecar.tsv -PforDbArchive=$IN/fordb_latest.zip
 -PforDbSha256=dc785f0ab5643bcb80e1aa1a28952bab7db4a712f95342a6ad94eda5061fb9d8
 -PimageCacheDir=/home/user/work/imgcache -PimageEmbedReport=$PWD/build/image-embed-report.json
 -x :otzariasqlite:downloadAcronymizer -x :packaging:downloadLexicalDb --no-daemon --stacktrace --max-workers=2)
mkdir -p /home/user/work/imgcache
S=$(date +%s); echo "=== $T $P start $(date -u +%FT%TZ)"
case $P in
 sefaria) ./gradlew :sefariasqlite:generateSefariaSqlite "${COMMON[@]}" "$@";;
 rest) ./gradlew generateSeforimDb -x :sefariasqlite:generateSefariaSqlite "${COMMON[@]}" "$@";;
 *) ./gradlew "$P" "${COMMON[@]}" "$@";;
esac
rc=$?
echo "=== $T $P end rc=$rc $(date -u +%FT%TZ) dur=$(( ($(date +%s)-S)/60 ))min"
exit $rc
