#!/usr/bin/env bash
# usage: run_ten.sh <bundle dir> <out.json> <phases> [tabs in window1]
set -u
bundle=$1; out=$2; phases=$3; ntabs=${4:-10}
. /root/probe-env.sh; export DISPLAY=${DISP:-:99}
lib=/root/lib44
mkdir -p /root/runs; root=$(mktemp -d /root/runs/root.XXXX)
mkdir -p "$root/home/.local/share/otzaria/books"
ln -s "$lib/seforim.db" "$root/home/.local/share/otzaria/books/seforim.db"
touch "$root/home/.local/share/otzaria/library_loaded.marker"
export HOME=$root/home XDG_DATA_HOME=$root/home/.local/share LANG=he_IL.UTF-8 LC_ALL=he_IL.UTF-8 LANGUAGE=he
"$bundle/otzaria" > "$root/first.log" 2>&1 & pid=$!
sleep 45; kill -9 $pid; sleep 1
db=$(find "$root/home" -name user_state.db | head -1); echo "user_state: $db"
python3 -I /work/m2/make_session_ten.py "$db" "$ntabs"
rm -rf "$root/home/.local/share/otzaria/index"
(cd /work/dev && HOME=/root dart run tool/zz_local/set_pref.dart "$root/home/.local/share/otzaria" key-auto-index-update false)
taskset -c ${CORE:-3} python3 -I /work/m/measure/idle_probe.py "$bundle/otzaria" "$out" "$phases"
cp "$HOME/idle_counters.jsonl" "$out.counters.jsonl" 2>/dev/null
echo "errors: $(grep -c 'FLUTTER ERROR\|Exception' "$out.app.log")"
echo "root: $root"
