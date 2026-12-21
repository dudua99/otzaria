# usage: run.sh <phase> <scen> [dir]
P=$1; S=$2; B=${3:-/tmp/w/base}
export PATH=/opt/flutter/bin:$PATH WPE_SDK=/opt/wpe-sdk PKG_CONFIG_PATH=/opt/wpe-sdk/lib/pkgconfig LD_LIBRARY_PATH=/opt/wpe-sdk/lib LIBRARY_PATH=/opt/wpe-sdk/lib JAVA_HOME=/usr/lib/jvm/java-17-openjdk-amd64 CC=clang CXX=clang++ CFLAGS=-Wno-error=unknown-warning-option CXXFLAGS=-Wno-error=unknown-warning-option LANG=he_IL.UTF-8 LC_ALL=he_IL.UTF-8 LANGUAGE=he DISPLAY=:99
unset RUST_BACKTRACE RUST_LIB_BACKTRACE
D=/tmp/w/shots_$P; rm -rf $D; mkdir -p $D /tmp/w/out
bash /tmp/w/shot_watch.sh $D /tmp/w/out $P > /tmp/w/watch_$P.log 2>&1 &
cd $B && flutter test integration_test/shots_7965_test.dart -d linux --timeout none --dart-define=SHOTS_DIR=$D --dart-define=SCEN=$S --dart-define=HEIGHT=900 > /tmp/w/run_$P.log 2>&1
echo "exit=$?" >> /tmp/w/run_$P.log
touch $D/finished.txt
