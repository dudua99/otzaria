cd /home/user/meas
. /tmp/w/env.sh
export CFLAGS=-Wno-error=unknown-warning-option CXXFLAGS=-Wno-error=unknown-warning-option
flutter build linux --profile > /tmp/w/build.log 2>&1
echo BUILD-EXIT=$? >> /tmp/w/build.log
