#!/usr/bin/env bash
# usage: run_idle.sh <bundle dir> <out.json> <phases>
set -u
bundle=$1; out=$2; phases=$3
. /opt/otzaria-probe-env.sh
lib=$HOME/.cache/otzaria-real-library/v44-20261218123905
root=$(mktemp -d /tmp/w/idle/root.XXXX)
mkdir -p "$root/home/.local/share/otzaria/books"
ln -s "$lib/books/seforim.db" "$root/home/.local/share/otzaria/books/seforim.db"
ln -s "$lib/books/lexical.db" "$root/home/.local/share/otzaria/books/lexical.db"
touch "$root/home/.local/share/otzaria/library_loaded.marker"
export HOME=$root/home XDG_DATA_HOME=$root/home/.local/share LANG=he_IL.UTF-8
# first launch creates the user state DB; killed hard so the session row stays
"$bundle/otzaria" > "$root/first.log" 2>&1 & pid=$!
sleep 45; kill -9 $pid; sleep 1
db=$(find "$root/home" -name user_state.db | head -1); echo "user_state: $db"
python3 -I /tmp/w/idle/make_session.py "$db"
rm -rf "$root/home/.local/share/otzaria/index"
(cd /home/user/perf && PATH=$PATH:/root/flutter/bin dart run tool/zz_local/set_pref.dart "$root/home/.local/share/otzaria" key-auto-index-update false)
python3 -I /tmp/w/idle/idle_probe.py "$bundle/otzaria" "$out" "$phases"
grep -c 'FLUTTER ERROR\|Exception' "$out.app.log"
