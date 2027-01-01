#!/usr/bin/env bash
# one long R run: time until the index payload db == fingerprint of v45, one core
set -u
out=/root/runs48/long; mkdir -p $out
root=/root/probe/root
. /opt/otzaria-probe-env.sh
export HOME=$root/home.base XDG_DATA_HOME=$root/home.base/.local/share LANG=he_IL.UTF-8 LC_ALL=he_IL.UTF-8 LANGUAGE=he DISPLAY=:99
db=/root/.cache/otzaria-real-library/v45-20261229144852/books/seforim.db
rsync -a --delete --exclude 'seforim.db' $root/home.snap/ $root/home.base/
ln -f $db $root/home.base/.local/share/otzaria/books/seforim.db
sync; sleep 2
t0=$(date +%s%3N); echo $t0 > $out/launch_epoch_ms
PROBE_OUT=$out/probe.json taskset -c 0 /root/wdev/build/linux/x64/profile/bundle/otzaria > $out/app.log 2>&1 & pid=$!
python3 -I /root/probe/sample.py $pid $out/threads.tsv 720 &
sp=$!
fp=$(python3 -c "import os,datetime;s=os.stat('$db');print(f'{s.st_size}|'+datetime.datetime.fromtimestamp(s.st_mtime,datetime.timezone.utc).strftime('%Y-%m-%dT%H:%M:%S.%f')[:-0]+'Z')")
echo "target $fp" > $out/poll.txt
while kill -0 $sp 2>/dev/null; do
  sleep 10
  python3 -c "import json;m=json.load(open('$root/home.base/.local/share/otzaria/index/library/meta.json'));p=json.loads(m['payload']);print($(date +%s%3N)-$t0, repr(p.get('db')), len(p.get('pending',[])), len(m['segments']))" >> $out/poll.txt 2>/dev/null
  if tail -n 1 $out/poll.txt | grep -q "'${fp%Z}"; then echo "DONE at $(( $(date +%s%3N)-t0 )) ms" >> $out/poll.txt; sleep 20; break; fi
done
kill $sp 2>/dev/null; kill -9 $pid 2>/dev/null; wait $pid 2>/dev/null
ln -f /root/.cache/otzaria-real-library/v44-20261218123905/books/seforim.db $root/home.base/.local/share/otzaria/books/seforim.db
echo finished >> $out/poll.txt
