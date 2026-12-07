#!/bin/bash
# usage: run.sh <tree> <phase: sefaria|rest|compress> [extra gradle args]
set -o pipefail
T=$1; P=$2; shift 2
export LANG=C.UTF-8 LC_ALL=C.UTF-8 JAVA_HOME=/home/user/jdk/jdk-25.0.5.1
cd /home/user/work/$T
IN=/home/user/work/in
COMMON=(-PexportDir=$IN/sefaria-extract -PsourceDir=$IN/otz-extract -PreleaseName=v41-local -PdbVersion=41
 -PinMemoryDb=false -PlinkerSidecar=$PWD/build/linker_sidecar.tsv -PforDbArchive=$IN/fordb_latest.zip
 -PforDbSha256=a2500c01df616af2dd107963ffb752fefa7f5d50d96653fb2e35a4174ec52097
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
