V=$1; F=$2
source /work/env.sh
W=/opt/wpe-$V/wpe-sdk
export WPE_SDK=$W PKG_CONFIG_PATH=$W/lib/pkgconfig LD_LIBRARY_PATH=$W/lib LIBRARY_PATH=$W/lib
export PATH=$F/flutter/bin:$PATH
cd /work/$V && flutter build linux --debug 2>&1 | tail -3 && rm -rf /work/app-$V && cp -a build/linux/x64/debug/bundle /work/app-$V && echo APP-OK
