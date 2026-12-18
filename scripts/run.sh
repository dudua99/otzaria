#!/bin/bash
# usage: run.sh <tree> <phase: sefaria|rest|full|<gradle task>> [extra gradle args]
set -o pipefail
T=$1; P=$2; shift 2
export LANG=C.UTF-8 LC_ALL=C.UTF-8 JAVA_HOME=/home/user/jdk/jdk-25.0.1+8
cd /home/user/work/$T
IN=/home/user/work/in
OTZROOT=$(dirname $(find $IN/otz-extract -maxdepth 2 -name manual_links_lineage.json | head -1))
COMMON=(-PexportDir=$IN/sefaria-extract -PsourceDir=$OTZROOT -PreleaseName=v44-local -PdbVersion=44
 -PinMemoryDb=false -PlinkerSidecar=$PWD/build/linker_sidecar.tsv -PforDbArchive=$IN/fordb_latest.zip
 -PforDbSha256=d6a67aca7b1de6e3d48519dd862a8ae0493ac703e730e7b29be85585422ea652
 -PimageCacheDir=/home/user/work/imgcache -PimageEmbedReport=$PWD/build/image-embed-report.json
 -x :otzariasqlite:downloadAcronymizer -x :packaging:downloadLexicalDb --no-daemon --stacktrace --max-workers=2 -PgeneratorHeap=9g)
mkdir -p /home/user/work/imgcache
S=$(date +%s); echo "=== $T $P start $(date -u +%FT%TZ)"
case $P in
 sefaria) ./gradlew :sefariasqlite:generateSefariaSqlite "${COMMON[@]}" "$@";;
 rest) ./gradlew generateSeforimDb -x :sefariasqlite:generateSefariaSqlite "${COMMON[@]}" "$@";;
 full) ./gradlew :sefariasqlite:jvmJar :otzariasqlite:jvmJar :generator-common:jvmJar :packaging:jvmJar "${COMMON[@]}" && { pkill -f KotlinCompileDaemon; sleep 5; ./gradlew generateSeforimDb "${COMMON[@]}" -Dorg.gradle.jvmargs=-Xmx3g -Pkotlin.compiler.execution.strategy=in-process "$@"; };;
 *) ./gradlew "$P" "${COMMON[@]}" -Dorg.gradle.jvmargs=-Xmx3g -Pkotlin.compiler.execution.strategy=in-process "$@";;
esac
rc=$?
echo "=== $T $P end rc=$rc $(date -u +%FT%TZ) dur=$(( ($(date +%s)-S)/60 ))min"
exit $rc
