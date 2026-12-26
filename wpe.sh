set -e
cd /tmp/w
bash download_verified_wpe_sdk.sh x86_64 2.48.7 ca7e706c0ec2f66623fede2c369e3e13339448843e125f2ccd1553f4a3c4bcaf /tmp/w/wpe.tar.zst
while ! command -v zstd >/dev/null; do sleep 10; done
sudo tar -C /opt -I zstd -xf /tmp/w/wpe.tar.zst && rm /tmp/w/wpe.tar.zst
ls /opt | grep -i wpe
mkdir -p deb && cd deb
U=http://old-releases.ubuntu.com/ubuntu/pool/main
curl -fsSLO $U/i/icu/libicu72_72.1-3ubuntu2_amd64.deb
curl -fsSLO $U/liba/libavif/libavif15_0.11.1-1ubuntu2_amd64.deb || curl -fsSLO http://old-releases.ubuntu.com/ubuntu/pool/universe/liba/libavif/libavif15_0.11.1-1ubuntu2_amd64.deb
curl -fsSLO $U/d/dav1d/libdav1d6_1.0.0-2_amd64.deb || curl -fsSLO http://old-releases.ubuntu.com/ubuntu/pool/universe/d/dav1d/libdav1d6_1.0.0-2_amd64.deb
for d in *.deb; do dpkg-deb -x $d x; done
sudo cp -a x/usr/lib/x86_64-linux-gnu/*.so* /opt/wpe-sdk/lib/
cd /tmp/w
curl -fsSL -o ljt.tar.gz https://github.com/libjpeg-turbo/libjpeg-turbo/releases/download/2.1.5/libjpeg-turbo-2.1.5.tar.gz
tar xzf ljt.tar.gz
while ! command -v cmake >/dev/null; do sleep 10; done
cd libjpeg-turbo-2.1.5 && mkdir -p b && cd b && cmake -G "Unix Makefiles" -DWITH_SIMD=OFF -DCMAKE_BUILD_TYPE=Release .. >/dev/null && make -j4 >/dev/null
sudo cp -a libjpeg.so.62* /opt/wpe-sdk/lib/
echo WPE-OK
