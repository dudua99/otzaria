# usage: pix.sh <worktree>  ; real-app reader pixel harness of 4278r (debug, Xvfb)
set -u
v=$1
source /opt/otzaria-probe-env.sh; export PATH=/opt/fl/flutter/bin:$PATH
export GIT_CONFIG_GLOBAL=/root/.gitconfig PUB_CACHE=/root/.pub-cache
export LANG=he_IL.UTF-8 LC_ALL=he_IL.UTF-8 LANGUAGE=he
export QA_BOOKS=${QA_BOOKS:-בראשית} QA_DPRS=${QA_DPRS:-1.25,1.75}
root=/tmp/w/q/home-$v; rm -rf $root; d=$root/.local/share/otzaria; mkdir -p $d/books
L=/root/.cache/otzaria-real-library/v44-20261218123905/books
ln -s $L/seforim.db $d/books/seforim.db; ln -s $L/lexical.db $d/books/lexical.db; touch $d/library_loaded.marker
n=$((90 + RANDOM % 9)); Xvfb ":$n" -screen 0 1280x800x24 -nolisten tcp >/dev/null 2>&1 & xp=$!; sleep 2
cd /tmp/w/$v
cp /tmp/qa/pix_test.dart integration_test/qa4278r_reader_pixels_test.dart
mkdir -p /tmp/w/q
[ -f build/linux/x64/debug/CMakeCache.txt ] || python3 tool/ci/prepare_native_build_dependencies.py --platform linux --arch x64 --mode debug > /tmp/w/q/native-$v.log 2>&1
rm -f /tmp/w/q/$v.tsv
DISPLAY=":$n" HOME=$root XDG_DATA_HOME=$root/.local/share QA_OUT=/tmp/w/q/$v.tsv QA_VARIANT=$v \
  timeout 60m flutter test integration_test/qa4278r_reader_pixels_test.dart -d linux > /tmp/w/q/$v.log 2>&1
echo "exit $?" >> /tmp/w/q/$v.log
kill $xp
