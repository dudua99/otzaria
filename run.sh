#!/bin/bash
# usage: run.sh <dev|fix> <probe|noprobe> [maxs]   (speed95, local only)
V=$1; P=$2; MAXS=${3:-1300}; source /work/env.sh
export HOME=/work/h-$V-$P; rm -rf $HOME; D=$HOME/.local/share/otzaria; mkdir -p $D/books $HOME/.config
cp /work/lib41/seforim.db $D/books/seforim.db; touch $D/library_loaded.marker
export LANG=he_IL.UTF-8 LC_ALL=he_IL.UTF-8 LANGUAGE=he IDXMODE=normal
OUT=/work/out/$V-$P; rm -rf $OUT; mkdir -p $OUT
export IDXT0=$(date +%s%3N)
if [ $P = probe ]; then export PAINTLOG=$OUT/paint.tsv; else unset PAINTLOG; fi
Xvfb :91 -screen 0 1600x1000x24 -nolisten tcp & XP=$!
export DISPLAY=:91; sleep 2
dbus-run-session -- bash -c "openbox >/dev/null 2>&1 & /work/bundle-$V/otzaria > $OUT/app.log 2>&1" &
sleep 5; PID=$(pgrep -n -f "bundle-$V/otzaria$"); echo "pid=$PID t0=$IDXT0" > $OUT/meta.txt
END=$(( $(date +%s) + MAXS ))
while kill -0 $PID 2>/dev/null; do
  ts=$(( $(date +%s%3N) - IDXT0 ))
  for t in /proc/$PID/task/*; do echo -e "$ts\t$(cat $t/comm)|${t##*/}\t$(awk '{print $14+$15}' $t/stat 2>/dev/null)"; done >> $OUT/threads.tsv
  [ -f $D/index/.done-probe ] && break
  [ $(date +%s) -gt $END ] && { echo TIMEOUT >> $OUT/meta.txt; break; }
  sleep 5
done
echo "end=$(( $(date +%s%3N) - IDXT0 ))" >> $OUT/meta.txt
cp $D/errors.txt $OUT/ 2>/dev/null; du -sh $D/index >> $OUT/meta.txt 2>/dev/null
kill $PID; sleep 3; kill -9 $PID 2>/dev/null; kill $XP
echo RUN-DONE >> $OUT/meta.txt
