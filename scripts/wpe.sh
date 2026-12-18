set -e
cd /home/user/work
until grep -q APT_OK apt.log; do sleep 10; grep -qE '^E:' apt.log && { echo APT_FAILED; exit 1; }; done
cd /home/user/otzaria
git show upstream/dev:tool/ci/download_verified_wpe_sdk.sh > /home/user/work/scripts/dl_wpe.sh
bash /home/user/work/scripts/dl_wpe.sh x86_64 2.48.7 ca7e706c0ec2f66623fede2c369e3e13339448843e125f2ccd1553f4a3c4bcaf /home/user/work/wpe.tar.zst
tar -C /opt -I zstd -xf /home/user/work/wpe.tar.zst
mkdir -p /home/user/work/lunar && cd /home/user/work/lunar
M=http://old-releases.ubuntu.com/ubuntu/pool/main
for u in $M/i/icu/libicu72_72.1-3ubuntu2_amd64.deb $M/liba/libavif/libavif15_0.11.1-1ubuntu2_amd64.deb http://old-releases.ubuntu.com/ubuntu/pool/universe/d/dav1d/libdav1d6_1.0.0-2_amd64.deb; do curl -fsSLO $u || curl -fsSLO ${u/universe/main} || curl -fsSLO ${u/main/universe}; done
for d in *.deb; do dpkg-deb -x $d x; done
find x -name '*.so*' -exec cp -a {} /opt/wpe-sdk/lib/ \;
cd /home/user/work && curl -fsSL -o ljt.tar.gz https://github.com/libjpeg-turbo/libjpeg-turbo/releases/download/2.1.5/libjpeg-turbo-2.1.5.tar.gz
tar xzf ljt.tar.gz && cd libjpeg-turbo-2.1.5 && mkdir -p b && cd b && cmake -G Ninja -DWITH_SIMD=OFF -DCMAKE_BUILD_TYPE=Release .. >/dev/null && ninja >/dev/null && cp -a libjpeg.so.62* /opt/wpe-sdk/lib/
PKG_CONFIG_PATH=/opt/wpe-sdk/lib/pkgconfig pkg-config --exists wpe-platform-2.0 && echo WPE_OK
