export PATH=/opt/flutter/bin:/root/.cargo/bin:/usr/local/bin:/usr/bin:/bin PUB_CACHE=/root/.pub-cache RUSTUP_HOME=/root/.rustup CARGO_HOME=/root/.cargo TMPDIR=/tmp/ttmp HOME=/home/tester
cd /work/dev && flutter test -j 2 --file-reporter json:/work/out/suite.json > /work/out/suite.log 2>&1
echo "exit=$?" >> /work/out/suite.log
