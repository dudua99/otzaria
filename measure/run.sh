#!/bin/bash
# usage: run.sh <name> <seconds> [binary]
# Starts the app (already-seeded session), records the screen with ffmpeg x11grab 60fps.
NAME=$1; SECS=${2:-12}; BIN=${3:-/home/user/otzaria/build/linux/x64/profile/bundle/otzaria}
OUT=/root/meas/out; mkdir -p $OUT
export DISPLAY=:99 LANG=he_IL.UTF-8 LC_ALL=he_IL.UTF-8 LANGUAGE=he
export LD_LIBRARY_PATH=/opt/wpe-sdk/lib
unset RUST_BACKTRACE RUST_LIB_BACKTRACE
ffmpeg -v error -y -f x11grab -framerate 60 -video_size 1920x1080 -draw_mouse 0 -i :99 -t $SECS -c:v libx264rgb -preset ultrafast -qp 0 $OUT/$NAME.mkv &
FF=$!
sleep 0.3
date +%s.%N > $OUT/$NAME.t0
"$BIN" > $OUT/$NAME.log 2>&1 &
APP=$!
wait $FF
kill $APP 2>/dev/null; sleep 1; kill -9 $APP 2>/dev/null
echo recorded $OUT/$NAME.mkv
