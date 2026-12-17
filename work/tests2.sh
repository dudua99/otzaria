#!/bin/bash
export LANG=C.UTF-8 LC_ALL=C.UTF-8 JAVA_HOME=/home/user/jdk/jdk-25.0.5.1
for t in t15 t17; do
  cd /home/user/work/$t; S=$(date +%s); echo "=== $t jvmTest start $(date -u +%FT%TZ) head $(git rev-parse --short HEAD)"
  ./gradlew :sefariasqlite:jvmTest --no-daemon --max-workers=2 --continue > /home/user/work/test_$t.log 2>&1; echo "=== $t rc=$? dur=$(( ($(date +%s)-S)/60 ))min"
  grep -a "tests completed\|FAILED\|BUILD" /home/user/work/test_$t.log | head -8
done
