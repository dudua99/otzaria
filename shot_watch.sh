#!/usr/bin/env bash
# Usage: shot_watch.sh <SHOTS_DIR> <OUT_DIR> <prefix>
# The screenshot test writes <SHOTS_DIR>/ready_<name>.txt and waits for done_<name>.txt.
# This script captures the Otzaria window (the real app on $DISPLAY) to <OUT_DIR>/<prefix>_<name>.png,
# then writes done_<name>.txt. It exits when <SHOTS_DIR>/finished.txt appears.
set -u
D=$1; O=$2; P=$3
mkdir -p "$D" "$O"
log() { echo "$(date -u +%H:%M:%S) $*" >> "$D/watch.log"; }
log "watching $D"
while [ ! -f "$D/finished.txt" ]; do
  for r in "$D"/ready_*.txt; do
    [ -e "$r" ] || continue
    n=$(basename "$r" .txt); n=${n#ready_}
    [ -f "$D/done_$n.txt" ] && continue
    f="$O/${P}_$n.png"
    # The app's top-level window; fall back to the whole screen.
    wid=$(timeout 5 xdotool search --onlyvisible --classname otzaria 2>/dev/null | tail -1)
    [ -n "$wid" ] || wid=$(timeout 5 xdotool search --onlyvisible --class otzaria 2>/dev/null | tail -1)
    if [ -n "$wid" ]; then
      timeout 15 import -window "$wid" "$f" 2>>"$D/watch.log"
    else
      timeout 15 import -window root "$f" 2>>"$D/watch.log"
    fi
    log "captured $n wid=${wid:-root} size=$(identify -format '%wx%h' "$f" 2>/dev/null)"
    : > "$D/done_$n.txt"
  done
  sleep 0.5
done
log "finished"
