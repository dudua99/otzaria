export PATH=$HOME/.cargo/bin:$HOME/sdk/flutter/bin:$PATH WPE_SDK=/opt/wpe-sdk PKG_CONFIG_PATH=/opt/wpe-sdk/lib/pkgconfig LD_LIBRARY_PATH=/opt/wpe-sdk/lib LIBRARY_PATH=/opt/wpe-sdk/lib JAVA_HOME=/usr/lib/jvm/java-17-openjdk-amd64 CC=clang CXX=clang++ CFLAGS=-Wno-error=unknown-warning-option CXXFLAGS=-Wno-error=unknown-warning-option
unset RUST_BACKTRACE RUST_LIB_BACKTRACE
cd /home/user/otzaria && flutter pub get --enforce-lockfile >/dev/null 2>&1
python3 tool/ci/prepare_native_build_dependencies.py --platform linux --arch x64 >/dev/null 2>&1
mkdir -p build/linux/x64/profile; [ -f build/linux/x64/debug/CMakeCache.txt ] && sed 's#/debug/#/profile/#g' build/linux/x64/debug/CMakeCache.txt > /dev/null
flutter build linux "$@"
echo BUILD_EXIT=$?
