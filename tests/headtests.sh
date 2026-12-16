#!/bin/bash
export LANG=C.UTF-8 LC_ALL=C.UTF-8 JAVA_HOME=/home/user/jdk/jdk-25.0.1
cd /home/user/work/h
mkdir -p /home/user/work/htest
G="./gradlew --no-daemon --continue --max-workers=1 -x :otzariasqlite:downloadAcronymizer -x :packaging:downloadLexicalDb"
run(){ # commit label tasks...
  c=$1; l=$2; shift 2
  git checkout -q -f $c && git apply /home/user/work/local_workarounds.diff
  rm -rf generator/*/build/test-results
  echo "=== $l ($c) $(date -u +%T)"; $G "$@" > /home/user/work/htest/$l.log 2>&1; echo "rc=$?"
  for f in generator/*/build/test-results/jvmTest/*.xml; do grep -o '<testsuite name="[^"]*" tests="[0-9]*" skipped="[0-9]*" failures="[0-9]*" errors="[0-9]*"' $f; done | awk -F'"' '{t+=$4;fl+=$8+$10; if($8+$10>0) print "  FAIL:",$2,$8+$10"/"$4} END{print "  total",t,"failed",fl}'
  git checkout -q -- .
}
run beabce5f head-full :sefariasqlite:jvmTest :otzariasqlite:jvmTest
B=$(git log --format=%H --grep='בדיקה שגם שורת המהדורה' fix); run $B t6805 :sefariasqlite:jvmTest --tests '*SefariaVersionsImportTest*' --tests '*SefariaStrayPercentMarkersTest*'
B=$(git log --format=%H --grep='בדיקת אימות: פסקאות חברותא' fix); run $B t6604 :otzariasqlite:jvmTest --tests '*HavroutaSandwichRunsTest*' --tests '*HavroutaCuratedContinuationsTest*'
B=$(git log --format=%H --grep='Teshuvot Rashi paragraphs stay' fix); run $B t7556 :sefariasqlite:jvmTest --tests '*SefariaUnletteredParagraphsTest*'
echo ALLDONE
