#!/bin/bash
export LANG=C.UTF-8 LC_ALL=C.UTF-8 JAVA_HOME=/home/user/jdk/jdk-25.0.1
cd /home/user/work/r
G="./gradlew --no-daemon --continue --max-workers=1 -x :otzariasqlite:downloadAcronymizer -x :packaging:downloadLexicalDb"
run(){ c=$1; l=$2; shift 2
  git checkout -q -f $c && git submodule update -q --init && git apply /home/user/work/local_workarounds.diff
  rm -rf generator/*/build/test-results
  echo "=== $l ($(git rev-parse --short HEAD)) $(date -u +%T)"; $G "$@" > /home/user/work/htest/$l.log 2>&1; echo "rc=$?"
  for f in generator/*/build/test-results/jvmTest/*.xml; do grep -o '<testsuite name="[^"]*" tests="[0-9]*" skipped="[0-9]*" failures="[0-9]*" errors="[0-9]*"' $f; done | awk -F'"' '{t+=$4;fl+=$8+$10; if($8+$10>0) print "  FAIL:",$2,$8+$10"/"$4; if($2~/Havrouta|StrayPercent|VersionsImport|Unlettered/) print "  ",$2,$4-$8-$10"/"$4} END{print "  total",t,"failed",fl}'
  git checkout -q -- .
}
run 1ccca151 rhead-full :sefariasqlite:jvmTest :otzariasqlite:jvmTest
run r6805 r6805 :sefariasqlite:jvmTest
run r6604 r6604 :otzariasqlite:jvmTest
run r7556 r7556 :sefariasqlite:jvmTest
echo ALLDONE
