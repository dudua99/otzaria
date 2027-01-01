#!/bin/bash
. /root/env.sh
export LANG=he_IL.UTF-8 LC_ALL=he_IL.UTF-8 LANGUAGE=he DISPLAY=:99 OTZARIA_DEBUG_OPEN_WINDOW_MS=25000 M43_N=${M43_N:-3}
cd /root/app/build/linux/x64/debug/bundle && timeout ${T:-75} ./otzaria > /root/w43_$1.log 2>&1
echo "EXIT $?" >> /root/w43_$1.log
