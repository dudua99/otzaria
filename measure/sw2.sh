#!/bin/bash
# start on tab 1 (בראשית), after $2 s press ctrl+2 (ברכות, never shown yet); record $3 s
NAME=$1; AT=$2; SECS=$3; BIN=$4
( sleep $AT; W=$(DISPLAY=:99 xdotool search --name "אוצריא" | tail -1); DISPLAY=:99 xdotool windowactivate --sync $W windowfocus --sync $W; sleep 0.3; date +%s.%N > /root/meas/out/$NAME.tswitch; DISPLAY=:99 xdotool key ctrl+Tab ) &
bash /root/meas/m/run.sh $NAME $SECS $BIN
