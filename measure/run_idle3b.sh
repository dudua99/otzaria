#!/usr/bin/env bash
# usage: run_idle3.sh <bundle dir> <out.json> <current tab 0 book|1 pdf|2 calendar> <phases>
set -u
bundle=$1; out=$2; cur=$3; phases=$4
. /root/probe-env.sh
lib=/root/lib44
mkdir -p /root/runs; root=$(mktemp -d /root/runs/root.XXXX)
mkdir -p "$root/home/.local/share/otzaria/books"
ln -s "$lib/seforim.db" "$root/home/.local/share/otzaria/books/seforim.db"
touch "$root/home/.local/share/otzaria/library_loaded.marker"
export HOME=$root/home XDG_DATA_HOME=$root/home/.local/share LANG=he_IL.UTF-8 LC_ALL=he_IL.UTF-8 LANGUAGE=he
unset RUST_BACKTRACE RUST_LIB_BACKTRACE
"$bundle/otzaria" > "$root/first.log" 2>&1 & pid=$!
sleep 45; kill -9 $pid; sleep 1
db=$(find "$root/home" -name user_state.db | head -1); echo "user_state: $db"
python3 -I /root/measure/make_session3.py "$db" "$cur"
rm -rf "$root/home/.local/share/otzaria/index"
(cd /root/wdev && HOME=/root PUB_CACHE=/root/.pub-cache /root/flutter/bin/dart run tool/zz_local/set_pref.dart "$root/home/.local/share/otzaria" key-auto-index-update false)
taskset -c 2 python3 -I /root/measure/idle_probe.py "$bundle/otzaria" "$out" "$phases"
cp "$HOME/idle_counters.jsonl" "$out.counters.jsonl" 2>/dev/null
echo "errors: $(grep -c 'FLUTTER ERROR\|Exception' "$out.app.log")"
