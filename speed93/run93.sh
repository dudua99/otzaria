. /tmp/w/env.sh
export CFLAGS=-Wno-error=unknown-warning-option CXXFLAGS=-Wno-error=unknown-warning-option
export LANG=he_IL.UTF-8 LC_ALL=he_IL.UTF-8 LANGUAGE=he
D=/root/.local/share/otzaria
find $D -mindepth 1 -maxdepth 1 ! -name books -exec rm -rf {} +
tar -C $D -xf /tmp/w/snap/data.tar
rm -f $D/logs/errors.txt /tmp/w/out/s93.txt
cd /home/user/meas2
dbus-run-session -- xvfb-run -a -s "-screen 0 1600x1000x24" bash -c "openbox >/dev/null 2>&1 & flutter test integration_test/speed93_probe_test.dart -d linux --timeout none" > /tmp/w/out/run93.txt 2>&1
echo RUN-EXIT=$? >> /tmp/w/out/run93.txt
