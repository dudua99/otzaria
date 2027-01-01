#!/bin/bash
# usage: win.sh <old|new> <tag> <action: open|observe>
V=$1; TAG=$2; ACT=$3
source /work/env.sh
W=/opt/wpe-$V/wpe-sdk
export LD_LIBRARY_PATH=$W/lib HOME="/work/בית" LANG=he_IL.UTF-8 LC_ALL=he_IL.UTF-8 LANGUAGE=he
OUT=/work/out/win-$TAG.txt; : > $OUT
log(){ echo "$(date -u +%T) $*" >> $OUT; }
Xvfb :77 -screen 0 1600x1000x24 -nolisten tcp & XP=$!
export DISPLAY=:77; sleep 2
eval $(dbus-launch --sh-syntax); openbox >/dev/null 2>&1 & sleep 2
B=/work/app-$V/otzaria
$B > /work/out/app-$TAG.txt 2>&1 & AP=$!
wins(){ for w in $(xdotool search --onlyvisible --name "אוצריא" 2>/dev/null); do log "  window $w name=\"$(xdotool getwindowname $w)\" geom=$(xdotool getwindowgeometry $w | tr '\n' ' ')"; done; }
sleep 60; log "after start:"; wins
if [ "$ACT" = open ] || [ "$ACT" = open2 ]; then
  M=$(xdotool search --onlyvisible --name "אוצריא" | head -1)
  xdotool windowactivate --sync $M; sleep 1; xdotool key --clearmodifiers ctrl+alt+n; sleep 8
  log "after ctrl+alt+n:"; wins
  N=$(xdotool search --onlyvisible --name "אוצריא" | grep -v "^$M$" | tail -1)
  [ -n "$N" ] && xdotool windowactivate --sync $N; sleep 2
  xdotool key --clearmodifiers ctrl+l; sleep 3; xdotool type --delay 60 'otzaria://open/book/103?index=5'; sleep 1; xdotool key Return; sleep 8
  log "after library-field link (ברכות) in the new window:"; wins
  xdotool key --clearmodifiers ctrl+l; sleep 3; xdotool type --delay 60 'otzaria://open/book/104?index=3'; sleep 1; xdotool key Return; sleep 8
  log "after library-field link (שבת) in the new window:"; wins; sleep 5; python3 -I /work/sess.py "$HOME/.local/share/otzaria/databases/user_state.db" >> $OUT 2>&1
  python3 -I /work/sess.py "$HOME/.local/share/otzaria/databases/user_state.db" >> $OUT 2>&1
  if [ "$ACT" = open2 ]; then log "ending the session with SIGTERM while both windows are open"; kill -TERM $AP; sleep 10; kill -0 $AP 2>/dev/null && log "still alive after TERM" && kill -9 $AP; else
  log "closing main window with alt+F4"
  xdotool windowactivate --sync $M; sleep 1; xdotool key --clearmodifiers alt+F4; sleep 8
  log "after alt+F4 on main:"; wins
  kill -0 $AP 2>/dev/null && { log "app still running; closing remaining windows"; for w in $(xdotool search --onlyvisible --name "אוצריא"); do xdotool windowactivate --sync $w; xdotool key --clearmodifiers alt+F4; sleep 5; done; }
  sleep 5; kill -0 $AP 2>/dev/null && log "app STILL running -> SIGTERM" && kill $AP
  fi
else
  sleep 15; log "after 60s:"; wins
  python3 -I /work/sess.py "$HOME/.local/share/otzaria/databases/user_state.db" >> $OUT 2>&1
  log "ending with SIGTERM"; kill -TERM $AP; sleep 10; kill -0 $AP 2>/dev/null && log "still alive after TERM" && kill -9 $AP
fi
sleep 3; log "app exited: $(kill -0 $AP 2>/dev/null && echo no || echo yes)"
python3 -I /work/sess.py "$HOME/.local/share/otzaria/databases/user_state.db" >> $OUT 2>&1
kill $XP 2>/dev/null; kill $DBUS_SESSION_BUS_PID 2>/dev/null
echo WIN-DONE >> $OUT
