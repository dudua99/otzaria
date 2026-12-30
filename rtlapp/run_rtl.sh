#!/bin/bash
# $1 = bundle dir; clicks at the first TARGET (offset inside a pair) and types x
B=$1; LOG=/tmp/w/rtl_$$.log
Xvfb :77 -screen 0 1280x800x24 >/dev/null 2>&1 & XP=$!; sleep 1
export DISPLAY=:77 GDK_BACKEND=x11
$B/rtlapp > $LOG 2>&1 & AP=$!
for i in $(seq 60); do grep -q READY $LOG && break; sleep 0.5; done
WID=$(xdotool search --pid $AP 2>/dev/null | tail -1)
eval $(xdotool getwindowgeometry --shell $WID); echo "window $X,$Y ${WIDTH}x$HEIGHT"
T=$(grep -m1 TARGET $LOG); echo "$T"
set -- $T
xdotool mousemove --sync $((X + $3)) $((Y + $4)) click 1; sleep 1
grep SEL $LOG | tail -1
xdotool type --delay 100 x; sleep 2
if kill -0 $AP 2>/dev/null; then echo "APP ALIVE"; grep SEL $LOG | tail -2; kill $AP; else wait $AP; echo "APP DIED exit=$?"; grep -i -E "terminate|what|wstring|abort" $LOG | head -3; fi
kill $XP
