PHASE=$1
cd /home/user/otzaria
export PATH=$HOME/flutter/bin:$PATH
export CC=clang CXX=clang++ CFLAGS=-Wno-error=unknown-warning-option CXXFLAGS=-Wno-error=unknown-warning-option JAVA_HOME=/usr/lib/jvm/java-17-openjdk-amd64 WPE_SDK=/opt/wpe-sdk PKG_CONFIG_PATH=/opt/wpe-sdk/lib/pkgconfig LD_LIBRARY_PATH=/opt/wpe-sdk/lib LIBRARY_PATH=/opt/wpe-sdk/lib
export LANG=he_IL.UTF-8 LC_ALL=he_IL.UTF-8 LANGUAGE=he
unset RUST_BACKTRACE RUST_LIB_BACKTRACE
export DISPLAY=:99
pgrep Xvfb >/dev/null || (Xvfb :99 -screen 0 1920x1080x24 -nolisten tcp & sleep 2; dbus-launch --exit-with-session openbox & sleep 2)
D=/tmp/shots_$PHASE; rm -rf $D; mkdir -p $D
bash ~/shots/shot_watch.sh $D /tmp/out $PHASE > $D/watch.log 2>&1 &
flutter test integration_test/shots_8379_test.dart -d linux --timeout none --dart-define=SHOTS_DIR=$D --dart-define=PHASE=$PHASE > $D/run.log 2>&1
echo exit=$? >> $D/run.log
touch $D/finished.txt
