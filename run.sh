#!/bin/bash
# usage: run.sh <phase>
P=$1; D=/tmp/w/shots_$P; rm -rf $D; mkdir -p $D
rm -rf /tmp/otzaria_* ~/.local/share/otzaria ~/.local/share/com.example.otzaria ~/Documents/otzaria* 2>/dev/null
source /tmp/w/env.sh
export DISPLAY=:99 LANG=he_IL.UTF-8 LC_ALL=he_IL.UTF-8 LANGUAGE=he NO_PROXY=127.0.0.1,localhost no_proxy=127.0.0.1,localhost
/tmp/w/watch.sh $D &
cd /home/user/otzaria
timeout 1500 flutter test integration_test/shots_dlverify30_test.dart -d linux --dart-define=SHOTS_DIR=$D --dart-define=SRV_PORT=8765 > $D/flutter.log 2>&1
echo "exit $?" >> $D/flutter.log
touch $D/finished.txt
