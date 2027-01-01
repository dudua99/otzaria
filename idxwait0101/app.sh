# usage: app.sh <tag> [env...]   (MIN=1 in env: minimize the window after 8 s)
TAG=$1; shift
. /tmp/w/env.sh
export LANG=he_IL.UTF-8 LC_ALL=he_IL.UTF-8 LANGUAGE=he
mkdir -p /tmp/w/out
env "$@" dbus-run-session -- xvfb-run -a -s "-screen 0 1600x1000x24" bash -c 'openbox >/dev/null 2>&1 & /home/user/meas/build/linux/x64/profile/bundle/otzaria & P=$!; if [ -n "$MIN" ]; then sleep 8; for w in $(xdotool search --pid $P 2>/dev/null); do xdotool windowminimize $w; done; echo "MINIMIZED $(date -u +%T) $(xdotool search --pid $P | wc -l) windows"; fi; wait $P' > /tmp/w/out/app-$TAG.log 2>&1
echo APP-EXIT=$? >> /tmp/w/out/app-$TAG.log
