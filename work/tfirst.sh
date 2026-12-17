export LANG=C.UTF-8 LC_ALL=C.UTF-8 JAVA_HOME=/home/user/jdk/jdk-25.0.5.1
cd /home/user/work/t15 && git checkout -q b5ad2e46 && ./gradlew :sefariasqlite:jvmTest --tests '*DeclaredBaseSeifNarrowingTest*' --no-daemon > /home/user/work/tfirst15a.log 2>&1; echo "7315 b5ad2e46 (test only) rc=$?"
git checkout -q 4125f923 && ./gradlew :sefariasqlite:jvmTest --tests '*DeclaredBaseSeifNarrowingTest*' --no-daemon > /home/user/work/tfirst15b.log 2>&1; echo "7315 4125f923 (fix1) rc=$?"
git checkout -q 53831960 && ./gradlew :sefariasqlite:jvmTest --tests '*DeclaredBaseSeifNarrowingTest*' --no-daemon > /home/user/work/tfirst15c.log 2>&1; echo "7315 53831960 (test2, before fix2) rc=$?"
git checkout -q 88bd3a37
cd /home/user/work/t17 && git checkout -q 278ea33f && ./gradlew :sefariasqlite:jvmTest --tests '*SynthesizeSeifimAltTocTest*' --no-daemon > /home/user/work/tfirst17.log 2>&1; echo "7317 278ea33f (test only) rc=$?"
git checkout -q 26cf6dd1
