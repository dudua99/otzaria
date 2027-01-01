set -x
export DEBIAN_FRONTEND=noninteractive
apt-get install -y -q build-essential clang-14 cmake libblkid1 libcurl4-openssl-dev libglib2.0-dev libgtk-3-dev liblzma5 liblzma-dev libsecret-1-dev libsoup-3.0-dev libwebkit2gtk-4.1-dev libxkbcommon-dev ninja-build openjdk-17-jdk-headless pkg-config xvfb xauth openbox imagemagick xdotool x11-utils dbus-x11 fonts-noto-core libgl1-mesa-dri libegl1 mesa-utils locales zstd libwoff1 libgstreamer-plugins-bad1.0-0 libgav1-1 libyuv0 jq
update-alternatives --install /usr/bin/clang clang /usr/bin/clang-14 100
update-alternatives --install /usr/bin/clang++ clang++ /usr/bin/clang++-14 100
locale-gen he_IL.UTF-8
cd /home/user/dev8706
bash tool/ci/download_verified_wpe_sdk.sh x86_64 2.48.7 aba3c8995830b2f8cd715a9c2d22ff92ecaf4df751fd7721150cc83020e82340 /tmp/wpe.tar.zst && tar -C /opt -I zstd -xf /tmp/wpe.tar.zst && rm /tmp/wpe.tar.zst
mkdir -p /tmp/lunar && cd /tmp/lunar
for u in pool/main/i/icu/libicu72_72.1-3ubuntu2_amd64.deb pool/main/liba/libavif/libavif15_0.11.1-1ubuntu2_amd64.deb pool/universe/d/dav1d/libdav1d6_1.0.0-2_amd64.deb pool/main/d/dav1d/libdav1d6_1.0.0-2_amd64.deb; do curl -fsSLO http://old-releases.ubuntu.com/ubuntu/$u || true; done
for d in *.deb; do dpkg-deb -x $d x; done
cp -a x/usr/lib/x86_64-linux-gnu/*.so* /opt/wpe-sdk/lib/
curl -fsSL -o ljt.tgz https://github.com/libjpeg-turbo/libjpeg-turbo/releases/download/2.1.5/libjpeg-turbo-2.1.5.tar.gz && tar xf ljt.tgz && cd libjpeg-turbo-2.1.5 && cmake -G Ninja -B b -DWITH_SIMD=OFF -DCMAKE_BUILD_TYPE=Release >/dev/null && ninja -C b >/dev/null && cp -a b/libjpeg.so.62* /opt/wpe-sdk/lib/
export PKG_CONFIG_PATH=/opt/wpe-sdk/lib/pkgconfig
pkg-config --print-errors --exists wpe-webkit-2.0 wpe-platform-2.0 wpe-platform-headless-2.0 wpe-1.0 && echo PKGOK
echo SETUP-DONE
