#!/usr/bin/env bash
# usage: run48.sh <bundle> <outdir> <N|R|T> <n> [seconds]   one core (taskset -c 0), warm page cache
# runs IN home.base (the library path is stored there), restored from home.snap before each run
# N: same v44 file as the index was built on; R: seforim.db replaced by v45; T: a byte-identical copy of v44 (new mtime)
set -u
bundle=$1; out=$2; mode=$3; n=$4; secs=${5:-60}
. /opt/otzaria-probe-env.sh
root=/root/probe/root
export HOME=$root/home.base XDG_DATA_HOME=$root/home.base/.local/share LANG=he_IL.UTF-8 LC_ALL=he_IL.UTF-8 LANGUAGE=he DISPLAY=:99
case $mode in N) db=/root/.cache/otzaria-real-library/v44-20261218123905/books/seforim.db;; R) db=/root/.cache/otzaria-real-library/v45-20261229144852/books/seforim.db;; T) db=/root/lib44copy/seforim.db;; esac
mkdir -p "$out"
for i in $(seq 1 $n); do
  d=$out/$mode-$i; mkdir -p $d
  rsync -a --delete --exclude 'seforim.db' $root/home.snap/ $root/home.base/
  ln -f $db $root/home.base/.local/share/otzaria/books/seforim.db
  cat $db > /dev/null  # warm page cache: the file itself, not its freshness, is measured
  sync; sleep 2
  t0=$(date +%s%3N)
  PROBE_OUT=$d/probe.json taskset -c 0 "$bundle/otzaria" > $d/app.log 2>&1 & pid=$!
  python3 -I /root/probe/sample.py $pid $d/threads.tsv $secs &
  sp=$!
  wait $sp
  python3 -c "import json,sys;m=json.load(open('$root/home.base/.local/share/otzaria/index/library/meta.json'));p=json.loads(m['payload']);print('payload db',repr(p.get('db')),'books',len(p.get('books',{})),'pending',len(p.get('pending',[])))" > $d/index_after.txt 2>&1
  kill -9 $pid 2>/dev/null; wait $pid 2>/dev/null
  echo "$t0" > $d/launch_epoch_ms
  ln -f /root/.cache/otzaria-real-library/v44-20261218123905/books/seforim.db $root/home.base/.local/share/otzaria/books/seforim.db
  echo "run $mode-$i done"
done
