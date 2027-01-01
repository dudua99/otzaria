V=$1; S=${2:-90}
source /work/env.sh
export LD_LIBRARY_PATH=/opt/wpe-$V/wpe-sdk/lib HOME="/work/בית" LANG=he_IL.UTF-8 LC_ALL=he_IL.UTF-8 LANGUAGE=he
Xvfb :78 -screen 0 1600x1000x24 -nolisten tcp 2>/dev/null & XP=$!
export DISPLAY=:78; sleep 2; eval $(dbus-launch --sh-syntax); openbox >/dev/null 2>&1 & sleep 1
/work/app-$V/otzaria > /work/out/probe-$V.txt 2>&1 & AP=$!
for i in $(seq 1 $((S/15))); do sleep 15; echo "t=$((i*15)) $(xwininfo -root -tree | grep -c 'אוצריא\|UTF8_STRING') $(for w in $(xdotool search --name 'אוצריא'); do xwininfo -id $w | grep 'Map State' | tr -d ' '; done | tr '\n' ' ')"; done
kill $AP; sleep 2; kill $XP $DBUS_SESSION_BUS_PID
