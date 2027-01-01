#!/bin/bash
. /root/env.sh
export LANG=he_IL.UTF-8 LC_ALL=he_IL.UTF-8 LANGUAGE=he DISPLAY=:99
T=$1; shift
cd /root/app && flutter test integration_test/speed43_test.dart -d linux --timeout none --dart-define=OUT=/root/m43.tsv --dart-define=TAG=$T "$@" > /root/m43_$T.log 2>&1
echo "EXIT $?" >> /root/m43_$T.log
