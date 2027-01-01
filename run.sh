#!/bin/bash
# usage: run.sh <normal|econ>   (idxapp0101, local only)
M=$1; T=${2:-}; source /work/env.sh
export HOME=/work/h-$M$T; rm -rf $HOME; D=$HOME/.local/share/otzaria; mkdir -p $D/books $HOME/.config
cp /work/lib41/seforim.db $D/books/seforim.db; touch $D/library_loaded.marker
export LANG=he_IL.UTF-8 LC_ALL=he_IL.UTF-8 LANGUAGE=he
OUT=/work/out/$M$T; rm -rf $OUT; mkdir -p $OUT
export IDXLOG=$OUT/events.tsv IDXT0=$(date +%s%3N)
if [ $M = normal ]; then export IDXMODE=normal; else unset IDXMODE; fi
Xvfb :9$([ $M = normal ] && echo 1 || echo 2) -screen 0 1600x1000x24 -nolisten tcp & XP=$!
export DISPLAY=:9$([ $M = normal ] && echo 1 || echo 2); sleep 2
dbus-run-session -- bash -c "openbox >/dev/null 2>&1 & /home/user/otzaria/build/linux/x64/debug/bundle/otzaria > $OUT/app.log 2>&1" & 
sleep 5; PID=$(pgrep -n -f 'bundle/otzaria$'); echo "pid=$PID t0=$IDXT0" > $OUT/meta.txt
END=$(( $(date +%s) + ${MAXS:-3000} ))
while kill -0 $PID 2>/dev/null; do
  ts=$(( $(date +%s%3N) - IDXT0 ))
  for t in /proc/$PID/task/*; do echo -e "$ts\t$(cat $t/comm)\t$(awk '{print $14+$15}' $t/stat 2>/dev/null)\t$(awk '{print $19}' $t/stat 2>/dev/null)"; done >> $OUT/threads.tsv
  grep -q jobMerged $OUT/events.tsv 2>/dev/null && { IDLE=$((${IDLE:-0}+1)); [ $IDLE -ge 4 ] && break; }
  [ $(date +%s) -gt $END ] && { echo TIMEOUT >> $OUT/meta.txt; break; }
  sleep 10
done
echo "end=$(( $(date +%s%3N) - IDXT0 ))" >> $OUT/meta.txt
cp $D/errors.txt $OUT/ 2>/dev/null; ls -la $D > $OUT/root.txt; du -sh $D/index >> $OUT/root.txt 2>/dev/null
kill $PID; sleep 3; kill -9 $PID 2>/dev/null; kill $XP
echo RUN-DONE >> $OUT/meta.txt
