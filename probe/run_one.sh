#!/bin/bash
# usage: run_one.sh <out-dir> <normal|weak> <skip: none|dict|fonts|dict,fonts> [secs-after-reveal=40]
# Launches the profile bundle on the real v44 library (fresh home), waits for REVEAL
# plus <secs>, takes the VM-service heap (mem.py), then stops the app.
set -u
out=$1; cpu=$2; skip=$3; secs=${4:-40}
bin=/home/user/build/build/linux/x64/profile/bundle
lib=/root/.cache/otzaria-real-library/v44-20261218123905
rm -rf "$out"; mkdir -p "$out"
root="$out/root"; data_root="$root/home/.local/share/otzaria"; mkdir -p "$data_root/books"
ln -s "$lib/books/seforim.db" "$data_root/books/seforim.db"
ln -s "$lib/books/lexical.db" "$data_root/books/lexical.db"
touch "$data_root/library_loaded.marker"
. /opt/otzaria-probe-env.sh
n=$((90 + RANDOM % 9)); Xvfb ":$n" -screen 0 1280x800x24 -nolisten tcp >/dev/null 2>&1 & xpid=$!
sleep 1
export DISPLAY=":$n" LANG=he_IL.UTF-8 LC_ALL=he_IL.UTF-8 LANGUAGE=he
prefix=()
if [ "$cpu" = weak ]; then
  for c in cpu cpuset memory; do mkdir -p /sys/fs/cgroup/$c/lst2_weak; done
  echo 100000 > /sys/fs/cgroup/cpu/lst2_weak/cpu.cfs_period_us
  echo 40000 > /sys/fs/cgroup/cpu/lst2_weak/cpu.cfs_quota_us
  echo 0 > /sys/fs/cgroup/cpuset/lst2_weak/cpuset.cpus
  cat /sys/fs/cgroup/cpuset/cpuset.mems > /sys/fs/cgroup/cpuset/lst2_weak/cpuset.mems
  echo 4G > /sys/fs/cgroup/memory/lst2_weak/memory.limit_in_bytes
  for c in cpu cpuset; do mkdir -p /sys/fs/cgroup/$c/lst2_gpu; done
  echo -1 > /sys/fs/cgroup/cpu/lst2_gpu/cpu.cfs_quota_us
  echo "1-$(( $(nproc) - 1 ))" > /sys/fs/cgroup/cpuset/lst2_gpu/cpuset.cpus
  cat /sys/fs/cgroup/cpuset/cpuset.mems > /sys/fs/cgroup/cpuset/lst2_gpu/cpuset.mems
  export LP_NUM_THREADS=$(( $(nproc) - 1 ))
  prefix=(bash -c 'for c in cpu cpuset memory; do echo $$ > /sys/fs/cgroup/$c/lst2_weak/cgroup.procs; done; exec "$@"' probe)
  # software raster threads go to the other cores (no GPU here), as in btn-harness
  ( for _ in $(seq 1 600); do app=$(pgrep -nx otzaria) && break; sleep 0.1; done
    moved=" "
    while [ -n "${app:-}" ] && [ -d "/proc/$app" ]; do
      for t in /proc/"$app"/task/*; do tid=${t##*/}
        case "$moved" in *" $tid "*) continue ;; esac
        case "$(cat "$t/comm" 2>/dev/null)" in io.flutter.ras*|llvmpipe-*)
          echo "$tid" > /sys/fs/cgroup/cpu/lst2_gpu/tasks 2>/dev/null && echo "$tid" > /sys/fs/cgroup/cpuset/lst2_gpu/tasks 2>/dev/null && moved="$moved$tid " ;; esac
      done; sleep 1
    done ) &
fi
skipv=$skip; [ "$skip" = none ] && skipv=
HOME="$root/home" XDG_DATA_HOME="$root/home/.local/share" PROBE_OUT="$out/probe.json" PROBE_SKIP="$skipv" \
  dbus-run-session -- "${prefix[@]}" "$bin/otzaria" > "$out/app.log" 2>&1 &
t0=$(date +%s)
while ! grep -qs REVEAL "$out/probe.json"; do sleep 0.5; [ $(( $(date +%s) - t0 )) -gt 240 ] && break; done
echo "reveal after $(( $(date +%s) - t0 )) s"
sleep "$secs"
uri=$(grep -oE 'http://127\.0\.0\.1:[0-9]+/[^ ]*' "$out/app.log" | head -1)
app=$(pgrep -nx otzaria)
[ -n "$app" ] && grep -E 'VmRSS|VmHWM' /proc/$app/status > "$out/rss.txt"
if [ -n "$uri" ]; then python3 /home/user/probe/tools/mem.py "$uri" "$out/mem.json" > /dev/null 2>"$out/mem.err"; else echo "no vm service uri" > "$out/mem.err"; fi
[ -n "${SNAP:-}" ] && [ -n "$uri" ] && timeout 600 /home/user/probe/snap/snap "$uri" "$out/snap.json" DictionaryLookupRepository LocationDatabase > /dev/null 2>"$out/snap.err"
pkill -TERM -x otzaria; sleep 3; pkill -KILL -x otzaria
kill $xpid 2>/dev/null; wait 2>/dev/null
echo done
