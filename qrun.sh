#!/bin/bash
# usage: qrun.sh <name>  (qa-idxapp0101, local only). Own probe: QALOG from IndexingBloc.onChange; /proc per-thread CPU every 5 s.
N=$1; source /work/env.sh
export HOME=/work/h-$N; rm -rf $HOME; D=$HOME/.local/share/otzaria; mkdir -p $D/books $HOME/.config
cp /work/lib41/seforim.db $D/books/seforim.db; touch $D/library_loaded.marker
export LANG=he_IL.UTF-8 LC_ALL=he_IL.UTF-8 LANGUAGE=he
OUT=/work/out/$N; rm -rf $OUT; mkdir -p $OUT; cp -r /work/bundle-$N $OUT/../bundle-run 2>/dev/null
export QALOG=$OUT/states.tsv
Xvfb :77 -screen 0 1600x1000x24 -nolisten tcp & XP=$!; export DISPLAY=:77; sleep 2
T0=$(date +%s%3N); echo "t0=$T0" > $OUT/meta.txt
dbus-run-session -- bash -c "openbox >/dev/null 2>&1 & /work/bundle-$N/otzaria > $OUT/app.log 2>&1" &
sleep 4; PID=$(pgrep -n -f "bundle-$N/otzaria$"); echo "pid=$PID" >> $OUT/meta.txt
END=$(( $(date +%s) + ${MAXS:-2400} )); IDLE=0
while kill -0 $PID 2>/dev/null; do
  ts=$(( $(date +%s%3N) - T0 ))
  for t in /proc/$PID/task/*; do echo -e "$ts\t$(cat $t/comm 2>/dev/null)\t$(awk '{print $14+$15}' $t/stat 2>/dev/null)"; done >> $OUT/threads.tsv
  P=$(awk '{print $14+$15}' /proc/$PID/stat); echo -e "$ts\t$P\t$(awk '{print $2+$3+$4+$6+$7+$8}' <(head -1 /proc/stat))\t$(awk '{print $5}' <(head -1 /proc/stat))" >> $OUT/system.tsv
  if grep -q IndexingComplete $OUT/states.tsv 2>/dev/null; then [ $((P-${LP:-0})) -lt 25 ] && IDLE=$((IDLE+1)) || IDLE=0; [ $IDLE -ge 4 ] && break; fi; LP=$P
  [ $(date +%s) -gt $END ] && { echo TIMEOUT >> $OUT/meta.txt; break; }
  sleep 5
done
echo "end=$(( $(date +%s%3N) - T0 ))" >> $OUT/meta.txt
cp $D/errors.txt $OUT/ 2>/dev/null; du -sh $D/index >> $OUT/meta.txt 2>/dev/null
kill $PID; sleep 3; kill -9 $PID 2>/dev/null; kill $XP
echo RUN-DONE >> $OUT/meta.txt
