#!/bin/bash
# usage: run.sh <tree> <phase: sefaria|rest|full|<gradle task>> [extra gradle args]
set -o pipefail
T=$1; P=$2; shift 2
export LANG=C.UTF-8 LC_ALL=C.UTF-8 JAVA_HOME=/home/user/jdk/jdk-25.0.5.1
cd /home/user/work/$T
IN=/home/user/work/in
OTZROOT=$(dirname $(find $IN/otz-extract -maxdepth 2 -name manual_links_lineage.json | head -1))
COMMON=(-PexportDir=$IN/sefaria-extract -PsourceDir=$OTZROOT -PreleaseName=v43-local -PdbVersion=43
 -PinMemoryDb=false -PlinkerSidecar=$PWD/build/linker_sidecar.tsv -PforDbArchive=$IN/fordb_latest.zip
 -PforDbSha256=50e77d9bf9c7f0b3e08ab17f957f99bd73a642c178896be59f2f358d2d183524
 -PimageCacheDir=/home/user/work/imgcache -PimageEmbedReport=$PWD/build/image-embed-report.json
 -x :otzariasqlite:downloadAcronymizer -x :packaging:downloadLexicalDb --no-daemon --stacktrace --max-workers=2)
mkdir -p /home/user/work/imgcache
S=$(date +%s); echo "=== $T $P start $(date -u +%FT%TZ)"
case $P in
 sefaria) ./gradlew :sefariasqlite:generateSefariaSqlite "${COMMON[@]}" "$@";;
 rest) ./gradlew generateSeforimDb -x :sefariasqlite:generateSefariaSqlite "${COMMON[@]}" "$@";;
 full) ./gradlew generateSeforimDb "${COMMON[@]}" "$@";;
 *) ./gradlew "$P" "${COMMON[@]}" "$@";;
esac
rc=$?
echo "=== $T $P end rc=$rc $(date -u +%FT%TZ) dur=$(( ($(date +%s)-S)/60 ))min"
exit $rc
