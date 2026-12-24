#!/bin/bash
# xdo1.sh: answers /tmp/xdo/req-<i> with one real mouse click.
n=${XDO_N:-20}
for i in $(seq 0 $((n-1))); do
  while [ ! -f /tmp/xdo/req-$i ]; do sleep 0.05; done
  read x y gap < /tmp/xdo/req-$i
  w=$(xdotool search --onlyvisible --pid "$(pgrep -nx otzaria)" 2>/dev/null | tail -1)
  xdotool mousemove --window "$w" "$x" "$y"; sleep 0.3
  xdotool click 1
  echo "$i x=$x y=$y win=$w" >> /tmp/xdo/xdo.log
  touch /tmp/xdo/done-$i
done
