# usage: run.sh <phase> <scen> <height>
P=$1; S=$2; H=$3
export PATH=/opt/fl/flutter/bin:$PATH WPE_SDK=/opt/wpe-sdk PKG_CONFIG_PATH=/opt/wpe-sdk/lib/pkgconfig LD_LIBRARY_PATH=/opt/wpe-sdk/lib LIBRARY_PATH=/opt/wpe-sdk/lib JAVA_HOME=/usr/lib/jvm/java-17-openjdk-amd64 CC=clang CXX=clang++ CFLAGS=-Wno-error=unknown-warning-option CXXFLAGS=-Wno-error=unknown-warning-option LANG=he_IL.UTF-8 LC_ALL=he_IL.UTF-8 LANGUAGE=he DISPLAY=:99
unset RUST_BACKTRACE RUST_LIB_BACKTRACE
D=/tmp/w/shots_$P; rm -rf $D; mkdir -p $D /tmp/w/out
bash /tmp/w/shot_watch.sh $D /tmp/w/out $P &
cd /home/user/base && flutter test integration_test/shots_7961r_test.dart -d linux --timeout none --dart-define=SHOTS_DIR=$D --dart-define=SCEN=$S --dart-define=HEIGHT=$H > /tmp/w/run_$P.log 2>&1
echo "exit=$?" >> /tmp/w/run_$P.log
touch $D/finished.txt
