#!/usr/bin/env bash
# usage: run82prof.sh <bundle> <out prefix> <seconds before sampling>
set -u
bundle=$1; out=$2; wait=$3
. /root/probe-env.sh
lib=/root/lib44
root=$(mktemp -d /root/runs/root.XXXX)
mkdir -p "$root/home/.local/share/otzaria/books"
ln -s "$lib/seforim.db" "$root/home/.local/share/otzaria/books/seforim.db"
touch "$root/home/.local/share/otzaria/library_loaded.marker"
export HOME=$root/home XDG_DATA_HOME=$root/home/.local/share LANG=he_IL.UTF-8 LC_ALL=he_IL.UTF-8 LANGUAGE=he
"$bundle/otzaria" > "$root/first.log" 2>&1 & pid=$!
sleep 45; kill -9 $pid; sleep 1
db=$(find "$root/home" -name user_state.db | head -1)
python3 -I /root/measure/make_session3.py "$db" 0 >/dev/null
rm -rf "$root/home/.local/share/otzaria/index"
(cd /root/wdev && HOME=/root /opt/flutter/bin/dart run tool/zz_local/set_pref.dart "$root/home/.local/share/otzaria" key-auto-index-update false) >/dev/null
taskset -c 3 "$bundle/otzaria" > "$out.app.log" 2>&1 & pid=$!
for i in $(seq 100); do uri=$(grep -o 'http://127.0.0.1:[0-9]*/[^ ]*' "$out.app.log" | head -1); [ -n "$uri" ] && break; sleep 0.05; done
taskset -c 2 /root/measure/cpuprof "$uri" 60 $wait > "$out.prof.txt" 2>&1
kill $pid; sleep 2; kill -9 $pid 2>/dev/null
echo done $root
