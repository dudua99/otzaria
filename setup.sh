#!/bin/bash
set -x
cd /root/env
export DEBIAN_FRONTEND=noninteractive
apt-get install -y -q build-essential clang-14 cmake libblkid1 libcurl4-openssl-dev libglib2.0-dev libgtk-3-dev liblzma5 liblzma-dev libsecret-1-dev libsoup-3.0-dev libwebkit2gtk-4.1-dev libxkbcommon-dev ninja-build openjdk-17-jdk-headless pkg-config xvfb xauth openbox imagemagick xdotool x11-utils dbus-x11 fonts-noto-core libgl1-mesa-dri libegl1 mesa-utils locales zstd libwoff1 libgstreamer-plugins-bad1.0-0 libgav1-1 libyuv0
update-alternatives --install /usr/bin/clang clang /usr/bin/clang-14 100
update-alternatives --install /usr/bin/clang++ clang++ /usr/bin/clang++-14 100
locale-gen he_IL.UTF-8
cd /home/user/otzaria && bash tool/ci/download_verified_wpe_sdk.sh x86_64 2.48.7 ca7e706c0ec2f66623fede2c369e3e13339448843e125f2ccd1553f4a3c4bcaf /root/env/wpe.tar.zst && tar -C /opt -I zstd -xf /root/env/wpe.tar.zst && rm /root/env/wpe.tar.zst
cd /root/env
B=http://old-releases.ubuntu.com/ubuntu/pool/main
for u in i/icu/libicu72_72.1-3ubuntu2_amd64.deb liba/libavif/libavif15_0.11.1-1ubuntu2_amd64.deb d/dav1d/libdav1d6_1.0.0-2_amd64.deb; do curl -fsSLO $B/$u || curl -fsSLO ${B/main/universe}/$u; done
for d in *.deb; do dpkg-deb -x $d x; done
cp -a x/usr/lib/x86_64-linux-gnu/*.so* /opt/wpe-sdk/lib/
curl -fsSL -o ljt.tar.gz https://github.com/libjpeg-turbo/libjpeg-turbo/releases/download/2.1.5/libjpeg-turbo-2.1.5.tar.gz && tar xf ljt.tar.gz && cd libjpeg-turbo-2.1.5 && mkdir -p b && cd b && cmake -G Ninja -DWITH_SIMD=OFF -DCMAKE_BUILD_TYPE=Release .. >/dev/null && ninja >/dev/null && cp -a libjpeg.so.62* /opt/wpe-sdk/lib/
cd /root/env
mkdir -p /root/.local/share/otzaria/books
V=v44-20261218123905
for p in 000 001; do curl -fSL --retry 3 -o db.part-$p https://github.com/Otzaria/SeforimLibrary/releases/download/$V/seforim-schema7.db.zst.part-$p; done
curl -fsSL --retry 3 -o manifest.json https://github.com/Otzaria/SeforimLibrary/releases/download/$V/seforim-schema7.db.zst.manifest.json
sha256sum db.part-* > db.sha
cat db.part-000 db.part-001 | zstd -d -o /root/.local/share/otzaria/books/seforim.db && rm db.part-*
touch /root/.local/share/otzaria/library_loaded.marker
PKG_CONFIG_PATH=/opt/wpe-sdk/lib/pkgconfig pkg-config --print-errors --exists wpe-webkit-2.0 wpe-platform-2.0 wpe-platform-headless-2.0 wpe-1.0 && echo PKGOK
echo SETUP-DONE
