set -x
cd /home/user/p89
update-alternatives --install /usr/bin/clang clang /usr/bin/clang-14 100
update-alternatives --install /usr/bin/clang++ clang++ /usr/bin/clang++-14 100
bash tool/ci/download_verified_wpe_sdk.sh x86_64 2.48.7 aba3c8995830b2f8cd715a9c2d22ff92ecaf4df751fd7721150cc83020e82340 /tmp/wpe.tar.zst && tar -C /opt -I zstd -xf /tmp/wpe.tar.zst && echo WPE_OK
mkdir -p /tmp/deb && cd /tmp/deb
for u in pool/main/i/icu/libicu72_72.1-3ubuntu2_amd64.deb pool/universe/liba/libavif/libavif15_0.11.1-1ubuntu2_amd64.deb pool/universe/d/dav1d/libdav1d6_1.0.0-2_amd64.deb; do curl -fsSLO http://old-releases.ubuntu.com/ubuntu/$u || echo FAIL $u; done
for d in *.deb; do dpkg-deb -x $d x; done; find x -name '*.so*' -exec cp -a {} /opt/wpe-sdk/lib/ \;
curl -fsSL https://github.com/libjpeg-turbo/libjpeg-turbo/releases/download/2.1.5/libjpeg-turbo-2.1.5.tar.gz | tar xz && cd libjpeg-turbo-2.1.5 && cmake -G Ninja -DWITH_SIMD=OFF -DCMAKE_BUILD_TYPE=Release -B b . >/dev/null && ninja -C b >/dev/null && cp -a b/libjpeg.so.62* /opt/wpe-sdk/lib/ && echo JPEG_OK
export PKG_CONFIG_PATH=/opt/wpe-sdk/lib/pkgconfig LD_LIBRARY_PATH=/opt/wpe-sdk/lib
pkg-config --print-errors --exists wpe-webkit-2.0 wpe-platform-2.0 wpe-platform-headless-2.0 wpe-1.0 && echo PC_OK
locale-gen he_IL.UTF-8
cd /home/user/p89 && export PATH=/opt/flutter/bin:$PATH && /opt/flutter/bin/flutter pub get > /tmp/w/pubget.log 2>&1; echo PUB=$?; python3 tool/ci/prepare_native_build_dependencies.py --platform linux --arch x64 --mode debug && echo PREP_OK
