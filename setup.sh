#!/bin/bash
# mem31 env setup (per notes/linuxshots/SHOTS.md section 1)
set -x
export DEBIAN_FRONTEND=noninteractive
apt-get install -y -q build-essential clang-14 cmake libblkid1 libcurl4-openssl-dev libglib2.0-dev libgtk-3-dev liblzma5 liblzma-dev libsecret-1-dev libsoup-3.0-dev libwebkit2gtk-4.1-dev libxkbcommon-dev ninja-build openjdk-17-jdk-headless pkg-config xvfb xauth zstd openbox x11-utils dbus-x11 fonts-noto-core libgl1-mesa-dri libegl1 mesa-utils libwoff1 libgstreamer-plugins-bad1.0-0 libgav1-1 libyuv0 locales heaptrack 2>&1 | tail -3
update-alternatives --install /usr/bin/clang clang /usr/bin/clang-14 100; update-alternatives --install /usr/bin/clang++ clang++ /usr/bin/clang++-14 100
cd /home/user/otzaria && bash tool/ci/download_verified_wpe_sdk.sh x86_64 2.48.7 ca7e706c0ec2f66623fede2c369e3e13339448843e125f2ccd1553f4a3c4bcaf /tmp/wpe.tar.zst && tar -C /opt -I zstd -xf /tmp/wpe.tar.zst && rm /tmp/wpe.tar.zst
cd /tmp && for u in "pool/main/i/icu/libicu72_72.1-3ubuntu2_amd64.deb" "pool/universe/liba/libavif/libavif15_0.11.1-1ubuntu2_amd64.deb" "pool/universe/d/dav1d/libdav1d6_1.0.0-2_amd64.deb"; do curl -fsSL -o x.deb "http://old-releases.ubuntu.com/ubuntu/$u" && rm -rf xx && dpkg-deb -x x.deb xx && cp -a xx/usr/lib/x86_64-linux-gnu/*.so* /opt/wpe-sdk/lib/ ; done
cd /tmp && curl -fsSL -o ljt.tgz https://github.com/libjpeg-turbo/libjpeg-turbo/releases/download/2.1.5/libjpeg-turbo-2.1.5.tar.gz && tar xzf ljt.tgz && cd libjpeg-turbo-2.1.5 && cmake -G Ninja -B b -DWITH_SIMD=OFF -DCMAKE_BUILD_TYPE=Release . >/dev/null && ninja -C b >/dev/null && cp -a b/libjpeg.so.62* /opt/wpe-sdk/lib/
PKG_CONFIG_PATH=/opt/wpe-sdk/lib/pkgconfig pkg-config --exists wpe-platform-2.0 && echo WPE_PC_OK
echo SETUP_DONE
