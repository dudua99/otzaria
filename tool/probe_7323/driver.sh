#!/bin/bash
# real X11 input driver: executes cmd_N.txt requests from the probe test
D=$1; n=1
while [ ! -f $D/finished.txt ]; do
  f=$D/cmd_$n.txt
  if [ -f $f ]; then
    c=$(cat $f); WID=$(xdotool search --name 'otzaria|אוצריא|Otzaria' 2>/dev/null | tail -1)
    case "$c" in
      activate) xdotool windowactivate --sync $WID 2>/dev/null; xdotool windowfocus --sync $WID; xdotool mousemove --window $WID 800 500;;
      key\ *) xdotool keydown --delay 60 ctrl; sleep 0.08; if [[ $c == *shift* ]]; then xdotool keydown shift; sleep 0.08; fi; xdotool key Tab; sleep 0.08; if [[ $c == *shift* ]]; then xdotool keyup shift; sleep 0.05; fi; xdotool keyup ctrl;;
      holdkey) xdotool keydown ctrl; sleep 0.1; xdotool key Tab; sleep 0.8; xdotool keydown shift; sleep 0.1; xdotool key Tab; sleep 0.1; xdotool keyup shift; sleep 0.05; xdotool keyup ctrl;;
      click\ *) set -- $c; xdotool mousemove --window $WID $2 $3 click 1;;
      drag\ *) set -- $c; xdotool mousemove --window $WID $2 $3 mousedown 1; sleep 0.1; xdotool mousemove --window $WID $(( ($2+$4)/2 )) $3; sleep 0.1; xdotool mousemove --window $WID $4 $5; sleep 0.1; xdotool mouseup 1;;
    esac
    echo "$(date +%T.%N) $n $c wid=$WID" >> $D/driver.log
    touch $D/ack_$n.txt; n=$((n+1))
  fi
  sleep 0.05
done
