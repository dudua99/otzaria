#!/bin/bash
# waits for drag_req.txt (window-local x y), drags with the real X mouse, holds until drag_release.txt
D=$1
export DISPLAY=:99
while [ ! -f $D/drag_req.txt ]; do [ -f $D/finished.txt ] && exit 0; sleep 0.5; done
read x y < $D/drag_req.txt
wid=$(xdotool search --onlyvisible --classname otzaria | tail -1)
eval $(xdotool getwindowgeometry --shell $wid)
echo "win X=$X Y=$Y W=$WIDTH H=$HEIGHT thumb=$x,$y" >> $D/drag.log
xdotool mousemove $((X+x)) $((Y+y)); sleep 0.5
xdotool mousedown 1; sleep 0.3
for i in $(seq 1 20); do xdotool mousemove $((X+x)) $((Y+y+8*i)); sleep 0.05; done
sleep 0.5; echo "down+moved to $((X+x)),$((Y+y+160))" >> $D/drag.log
: > $D/drag_down.txt
while [ ! -f $D/drag_release.txt ]; do sleep 0.3; done
xdotool mouseup 1; sleep 0.3
xdotool mousemove $((X+40)) $((Y+400))
: > $D/drag_up.txt
