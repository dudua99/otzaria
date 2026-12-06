#!/bin/bash
# scenario 2: start on a text tab, switch with ctrl+Tab to the PDF tab after $2 s; record $3 s total
NAME=$1; AT=${2:-12}; SECS=${3:-24}
( sleep $AT; W=$(DISPLAY=:99 xdotool search --name "אוצריא" | tail -1); DISPLAY=:99 xdotool windowactivate --sync $W windowfocus --sync $W; sleep 0.3; DISPLAY=:99 xdotool key ctrl+5; date +%s.%N > /root/meas/out/$NAME.tswitch ) &
/root/meas/run.sh $NAME $SECS $4
