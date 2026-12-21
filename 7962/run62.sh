# usage: run62.sh <phase> <checkout>
P=$1; C=$2
export PATH=/opt/fl/flutter/bin:$PATH WPE_SDK=/opt/wpe-sdk PKG_CONFIG_PATH=/opt/wpe-sdk/lib/pkgconfig LD_LIBRARY_PATH=/opt/wpe-sdk/lib LIBRARY_PATH=/opt/wpe-sdk/lib JAVA_HOME=/usr/lib/jvm/java-17-openjdk-amd64 CC=clang CXX=clang++ CFLAGS=-Wno-error=unknown-warning-option CXXFLAGS=-Wno-error=unknown-warning-option LANG=he_IL.UTF-8 LC_ALL=he_IL.UTF-8 LANGUAGE=he DISPLAY=:99
unset RUST_BACKTRACE RUST_LIB_BACKTRACE
D=/tmp/w/s62_$P; rm -rf $D; mkdir -p $D /tmp/w/out62
bash /tmp/w/shot_watch.sh $D /tmp/w/out62 $P &
cd $C && flutter test integration_test/shots_7962_test.dart -d linux --timeout none --dart-define=SHOTS_DIR=$D --dart-define=PHASE=$P > /tmp/w/run62_$P.log 2>&1
echo "exit=$?" >> /tmp/w/run62_$P.log
touch $D/finished.txt
