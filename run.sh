cd /home/user/otzaria
export PATH=$HOME/flutter/bin:$HOME/.cargo/bin:$PATH WPE_SDK=/opt/wpe-sdk PKG_CONFIG_PATH=/opt/wpe-sdk/lib/pkgconfig LD_LIBRARY_PATH=/opt/wpe-sdk/lib LIBRARY_PATH=/opt/wpe-sdk/lib JAVA_HOME=/usr/lib/jvm/java-17-openjdk-amd64 CC=clang CXX=clang++ CFLAGS=-Wno-error=unknown-warning-option CXXFLAGS=-Wno-error=unknown-warning-option
Xvfb :99 -screen 0 1600x1000x24 >/dev/null 2>&1 &
XV=$!
sleep 2
export DISPLAY=:99
openbox >/dev/null 2>&1 &
OB=$!
rm -rf /tmp/w/mem; mkdir -p /tmp/w/mem
timeout 5400 flutter drive --profile -d linux --driver=test_driver/integration_test.dart --target=integration_test/mem77_test.dart --dart-define=MEM_OUT=/tmp/w/mem --dart-define=CYCLES=12 --dart-define=WAIT_MIN=2
echo DRIVE-EXIT=$?
kill $OB $XV
