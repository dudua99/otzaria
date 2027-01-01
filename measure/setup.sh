set -x
exec > /work/setup.log 2>&1
export DEBIAN_FRONTEND=noninteractive
# library download in parallel
( mkdir -p /work/lib && cd /work/lib && for p in 000 001 002; do curl -fSL --retry 3 -o seforim.zst.part-$p https://github.com/Otzaria/SeforimLibrary/releases/download/v44-20261218123905/seforim-schema7.db.zst.part-$p || rm -f seforim.zst.part-$p; done; cat seforim.zst.part-* > s.zst && rm seforim.zst.part-* && mkdir -p /root/.local/share/otzaria/books && zstd -d -f -o /root/.local/share/otzaria/books/seforim.db s.zst && rm s.zst && sha256sum /root/.local/share/otzaria/books/seforim.db > /work/lib/sha.txt; echo LIB_DONE >> /work/lib/sha.txt ) > /work/lib.log 2>&1 &
( curl -fSL https://storage.googleapis.com/flutter_infra_release/releases/stable/linux/flutter_linux_3.50.1-stable.tar.xz | tar -xJ -C /opt && git config --global --add safe.directory '*' && /opt/flutter/bin/flutter --version && /opt/flutter/bin/flutter config --enable-linux-desktop --no-analytics; echo FLUTTER_DONE ) > /work/flutter.log 2>&1 &
apt-get update -y -q
apt-get install -y -q build-essential clang-14 cmake libblkid1 libcurl4-openssl-dev libglib2.0-dev libgtk-3-dev liblzma5 liblzma-dev libsecret-1-dev libsoup-3.0-dev libwebkit2gtk-4.1-dev libxkbcommon-dev ninja-build openjdk-17-jdk-headless pkg-config xvfb xauth zstd openbox xdotool x11-utils dbus-x11 fonts-noto-core libgl1-mesa-dri libegl1 mesa-utils locales libwoff1 libgstreamer-plugins-bad1.0-0 libgav1-1 libyuv0 sqlite3 linux-tools-common strace
locale-gen he_IL.UTF-8
update-alternatives --install /usr/bin/clang clang /usr/bin/clang-14 100
update-alternatives --install /usr/bin/clang++ clang++ /usr/bin/clang++-14 100
cd /home/user/otzaria && git show upstream/dev:tool/ci/download_verified_wpe_sdk.sh > /work/wpe.sh && bash /work/wpe.sh x86_64 2.48.7 aba3c8995830b2f8cd715a9c2d22ff92ecaf4df751fd7721150cc83020e82340 /work/wpe.tar.zst && tar -C /opt -I zstd -xf /work/wpe.tar.zst && rm /work/wpe.tar.zst
# bookworm sonames
mkdir -p /work/debs && cd /work/debs
for u in pool/main/i/icu/libicu72_72.1-3ubuntu2_amd64.deb pool/universe/liba/libavif/libavif15_0.11.1-1ubuntu2_amd64.deb pool/universe/d/dav1d/libdav1d6_1.0.0-2_amd64.deb; do curl -fSLO http://old-releases.ubuntu.com/ubuntu/$u; done
for d in *.deb; do dpkg-deb -x $d x; done
cp -a x/usr/lib/x86_64-linux-gnu/*.so* /opt/wpe-sdk/lib/
curl -fSL https://github.com/libjpeg-turbo/libjpeg-turbo/releases/download/2.1.5/libjpeg-turbo-2.1.5.tar.gz | tar xz && cd libjpeg-turbo-2.1.5 && cmake -G Ninja -DWITH_SIMD=OFF -DCMAKE_BUILD_TYPE=Release -B b . && ninja -C b && cp -a b/libjpeg.so.62* /opt/wpe-sdk/lib/
rustup update stable
wait
echo SETUP_DONE
