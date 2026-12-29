#!/bin/bash
# usage: bis.sh <commit> <flutter_bin_dir> <tag>
C=$1; FB=$2; T=$3
cd /home/user/wp1 && git checkout -q -f $C && git clean -qfd lib >/dev/null 2>&1
export PATH=$FB:$PATH
timeout 900 flutter pub get >/home/user/q/pg_$T.log 2>&1 || { echo "pubget-fail $T"; exit 1; }
mkdir -p test/fv && cp /home/user/wrel/test/fv/fv_letters_test.dart test/fv/
if grep -q "titlesByBookId" lib/data/cache/acronyms_cache.dart 2>/dev/null && grep -q "aliasRules" lib/data/cache/acronyms_cache.dart; then cp /home/user/q/fv_letters_test.dart test/fv/;
elif grep -q "aliasRules" lib/data/cache/acronyms_cache.dart 2>/dev/null; then cp /home/user/q/fv_letters_alias_only.dart test/fv/fv_letters_test.dart; fi
[ -f lib/settings/engine/app_settings_store.dart ] || sed -i "s#import 'package:otzaria/settings/engine/app_settings_store.dart';#import 'package:flutter_settings_screens/flutter_settings_screens.dart';#" test/fv/fv_letters_test.dart
FV_DB=/home/user/db/seforim.db FV_Q=/home/user/q/letters.txt FV_OUT=/home/user/q/L_$T.tsv FV_TOP=1 FV_REP=5 timeout 1800 flutter test test/fv/fv_letters_test.dart > /home/user/q/L_$T.log 2>&1
tail -n 1 /home/user/q/L_$T.log | cut -c1-80
grep -m3 "Error:" /home/user/q/L_$T.log | cut -c1-200
cd /home/user/q && python3 lt.py L_$T.tsv 2>/dev/null
