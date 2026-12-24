#!/bin/bash
# usage: run.sh <worktree> <variant> ; runs the qa4278 pixel test in the real app (debug, Xvfb 1280x800, real v44 data)
set -u
wt=$1; v=$2
source /opt/otzaria-probe-env.sh; export PATH=/root/flutter/bin:$PATH
export LANG=he_IL.UTF-8 LC_ALL=he_IL.UTF-8 LANGUAGE=he
lib=/root/.cache/otzaria-real-library/v44-20261218123905
root=/root/q/home-$v; rm -rf $root; d=$root/.local/share/otzaria; mkdir -p $d/books
ln -s $lib/books/seforim.db $d/books/seforim.db; ln -s $lib/books/lexical.db $d/books/lexical.db; ln -s $lib/index $d/index; touch $d/library_loaded.marker
printf "[safe]\n\tdirectory = *\n" > $root/.gitconfig; export PUB_CACHE=/root/.pub-cache
n=$((90 + RANDOM % 9)); Xvfb ":$n" -screen 0 1280x800x24 -nolisten tcp >/dev/null 2>&1 & xp=$!; sleep 2
cd $wt
[ -f build/linux/x64/debug/CMakeCache.txt ] || python3 tool/ci/prepare_native_build_dependencies.py --platform linux --arch x64 --mode debug > /root/q/native-$v.log 2>&1
rm -f /root/q/$v.tsv
DISPLAY=":$n" HOME=$root XDG_DATA_HOME=$root/.local/share QA_OUT=/root/q/$v.tsv QA_VARIANT=$v \
  timeout 50m flutter test integration_test/qa4278_pixels_test.dart -d linux > /root/q/$v.log 2>&1
echo "exit $?" >> /root/q/$v.log
kill $xp
