env: /tmp/w/env.sh
export PATH=/opt/flutter/bin:$PATH WPE_SDK=/opt/wpe-sdk PKG_CONFIG_PATH=/opt/wpe-sdk/lib/pkgconfig LD_LIBRARY_PATH=/opt/wpe-sdk/lib LIBRARY_PATH=/opt/wpe-sdk/lib JAVA_HOME=/usr/lib/jvm/java-17-openjdk-amd64 CC=clang CXX=clang++ CFLAGS=-Wno-error=unknown-warning-option CXXFLAGS=-Wno-error=unknown-warning-option
unset RUST_BACKTRACE RUST_LIB_BACKTRACE
export LANG=he_IL.UTF-8 LC_ALL=he_IL.UTF-8 LANGUAGE=he DISPLAY=:99
run: cd <dev d568bacbf checkout> && flutter test integration_test/smoke0101d_test.dart -d linux --dart-define=OUT=/tmp/w/out --dart-define=PHASE=A (then B, C, D) on Xvfb :99 + openbox, he_IL
