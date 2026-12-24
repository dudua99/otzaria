#!/usr/bin/env bash
# One-time setup of a Linux machine (Ubuntu 24.04 cloud container, root) for the
# action probe: the packages of the CI job "Build (Linux)", the WPE runtime SDK,
# the Debian-bookworm sonames the SDK links against, a Hebrew locale and Xvfb.
# Idempotent; writes the environment to source into /opt/otzaria-probe-env.sh.
#
# On Ubuntu 24.04 the SDK (built for Debian bookworm) needs libicu72, libavif15,
# libdav1d6 (taken from Ubuntu lunar on old-releases.ubuntu.com) and libjpeg.so.62
# (built from libjpeg-turbo 2.1.5). See notes/linuxshots/SHOTS.md in cloud-notes.
set -euo pipefail
repo="$(cd "$(dirname "$0")/../.." && pwd)"
wpe=/opt/wpe-sdk

export DEBIAN_FRONTEND=noninteractive
apt-get install -y -q build-essential clang-14 cmake libblkid1 libcurl4-openssl-dev \
  libglib2.0-dev libgtk-3-dev liblzma5 liblzma-dev libsecret-1-dev libsoup-3.0-dev \
  libwebkit2gtk-4.1-dev libxkbcommon-dev ninja-build openjdk-17-jdk-headless pkg-config \
  xvfb xauth openbox xdotool x11-utils dbus-x11 locales fonts-noto-core zstd cpulimit \
  libwoff1 libgstreamer-plugins-bad1.0-0 libgav1-1 libyuv0 libgl1-mesa-dri libegl1 \
  nasm >/dev/null
update-alternatives --install /usr/bin/clang clang /usr/bin/clang-14 100 >/dev/null
update-alternatives --install /usr/bin/clang++ clang++ /usr/bin/clang++-14 100 >/dev/null
locale-gen he_IL.UTF-8 >/dev/null

if [ ! -f "$wpe/lib/pkgconfig/wpe-webkit-2.0.pc" ]; then
  bash "$repo/tool/ci/download_verified_wpe_sdk.sh" x86_64 2.48.7 \
    ca7e706c0ec2f66623fede2c369e3e13339448843e125f2ccd1553f4a3c4bcaf /tmp/wpe.tar.zst
  tar -C /opt -I zstd -xf /tmp/wpe.tar.zst
  rm -f /tmp/wpe.tar.zst
fi

work=$(mktemp -d)
lunar=https://old-releases.ubuntu.com/ubuntu/pool/main
for deb in i/icu/libicu72_72.1-3ubuntu2_amd64.deb \
           liba/libavif/libavif15_0.11.1-1ubuntu2_amd64.deb \
           d/dav1d/libdav1d6_1.0.0-2_amd64.deb; do
  name=$(basename "$deb")
  so_marker="$wpe/lib/.lunar-${name%%_*}"
  [ -f "$so_marker" ] && continue
  curl -fsSL -o "$work/$name" "$lunar/$deb" || curl -fsSL -o "$work/$name" "${lunar/main/universe}/$deb"
  dpkg-deb -x "$work/$name" "$work/x"
  cp -a "$work"/x/usr/lib/x86_64-linux-gnu/*.so.* "$wpe/lib/"
  touch "$so_marker"
done
if [ ! -e "$wpe/lib/libjpeg.so.62" ]; then
  curl -fsSL -o "$work/jt.tar.gz" \
    https://github.com/libjpeg-turbo/libjpeg-turbo/releases/download/2.1.5/libjpeg-turbo-2.1.5.tar.gz
  tar -C "$work" -xzf "$work/jt.tar.gz"
  cmake -S "$work/libjpeg-turbo-2.1.5" -B "$work/jt-build" -G Ninja -DWITH_SIMD=OFF \
    -DCMAKE_BUILD_TYPE=Release -DCMAKE_INSTALL_PREFIX="$work/jt-install" >/dev/null
  cmake --build "$work/jt-build" >/dev/null
  cmake --install "$work/jt-build" >/dev/null
  cp -a "$work"/jt-install/lib*/libjpeg.so.62* "$wpe/lib/"
fi
rm -rf "$work"

cat > /opt/otzaria-probe-env.sh <<EOF
export WPE_SDK=$wpe PKG_CONFIG_PATH=$wpe/lib/pkgconfig LD_LIBRARY_PATH=$wpe/lib LIBRARY_PATH=$wpe/lib
export JAVA_HOME=/usr/lib/jvm/java-17-openjdk-amd64 CC=clang CXX=clang++
export CFLAGS=-Wno-error=unknown-warning-option CXXFLAGS=-Wno-error=unknown-warning-option
# With RUST_BACKTRACE=1 the app segfaults a few seconds after start (SHOTS.md, run 6660).
unset RUST_BACKTRACE RUST_LIB_BACKTRACE
EOF
. /opt/otzaria-probe-env.sh
pkg-config --print-errors --exists wpe-webkit-2.0 wpe-platform-2.0 wpe-platform-headless-2.0 wpe-1.0
echo "probe environment ready: source /opt/otzaria-probe-env.sh"
