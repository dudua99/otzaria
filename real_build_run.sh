#!/bin/bash
T=$1
export LANG=C.UTF-8 LC_ALL=C.UTF-8 JAVA_HOME=/usr/lib/jvm/java-21-openjdk-amd64
cd /root/libwork/$T
mkdir -p /root/work/imgcache /root/work/out
S=$(date +%s); echo "=== $T start $(date -u +%FT%TZ)"
./gradlew :sefariasqlite:generateSefariaSqlite -PexportDir=/root/work/in/sefaria-extract -PseforimDb=/root/work/out/$T.db -PinMemoryDb=false -PforDbArchive=/root/work/in/fordb_latest.zip -PforDbSha256=dc785f0ab5643bcb80e1aa1a28952bab7db4a712f95342a6ad94eda5061fb9d8 -PimageCacheDir=/root/work/imgcache -PimageEmbedReport=/root/work/out/$T-img.json -PlinkerSidecar=/root/work/out/$T-sidecar.tsv --no-daemon --max-workers=2 > /root/work/out/$T.log 2>&1
rc=$?
echo "=== $T end rc=$rc dur=$(( ($(date +%s)-S)/60 ))min"
grep -E "Inline anchors" /root/work/out/$T.log | cut -c1-1500
