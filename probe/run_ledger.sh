#!/bin/bash
# usage: run_ledger.sh <out-dir> <cpu normal|weak> [seconds-after-reveal=60] [binary-dir]
set -u
out=$1; cpu=$2; secs=${3:-60}; bin=${4:-/home/user/ll/build/linux/x64/profile/bundle}
lib=/root/.cache/otzaria-real-library/v44-20261218123905
rm -rf "$out"; mkdir -p "$out/ledger"
root="$out/root"; mkdir -p "$root/home"
data_root="$root/home/.local/share/otzaria"; mkdir -p "$data_root/books"
ln -s "$lib/books/seforim.db" "$data_root/books/seforim.db"
ln -s "$lib/books/lexical.db" "$data_root/books/lexical.db"
ln -s "$lib/index" "$data_root/index"
touch "$data_root/library_loaded.marker"
if [ -d /home/user/seed/template-home ]; then cp -a /home/user/seed/template-home/. "$root/home/"; fi
. /opt/otzaria-probe-env.sh
n=$((90 + RANDOM % 9)); Xvfb ":$n" -screen 0 1280x800x24 -nolisten tcp >/dev/null 2>&1 & xpid=$!
sleep 1
export DISPLAY=":$n" LANG=he_IL.UTF-8 LC_ALL=he_IL.UTF-8
prefix=()
if [ "$cpu" = weak ]; then
  mkdir -p /sys/fs/cgroup/cpu/action_probe_weak /sys/fs/cgroup/cpuset/action_probe_weak /sys/fs/cgroup/memory/action_probe_weak
  echo 100000 > /sys/fs/cgroup/cpu/action_probe_weak/cpu.cfs_period_us
  echo 40000 > /sys/fs/cgroup/cpu/action_probe_weak/cpu.cfs_quota_us
  echo 0 > /sys/fs/cgroup/cpuset/action_probe_weak/cpuset.cpus
  cat /sys/fs/cgroup/cpuset/cpuset.mems > /sys/fs/cgroup/cpuset/action_probe_weak/cpuset.mems
  echo 4G > /sys/fs/cgroup/memory/action_probe_weak/memory.limit_in_bytes
  mkdir -p /sys/fs/cgroup/cpu/action_probe_gpu /sys/fs/cgroup/cpuset/action_probe_gpu
  echo -1 > /sys/fs/cgroup/cpu/action_probe_gpu/cpu.cfs_quota_us
  echo "1-$(( $(nproc) - 1 ))" > /sys/fs/cgroup/cpuset/action_probe_gpu/cpuset.cpus
  cat /sys/fs/cgroup/cpuset/cpuset.mems > /sys/fs/cgroup/cpuset/action_probe_gpu/cpuset.mems
  export LP_NUM_THREADS=$(( $(nproc) - 1 ))
  prefix=(bash -c 'for c in cpu cpuset memory; do echo $$ > /sys/fs/cgroup/$c/action_probe_weak/cgroup.procs; done; exec "$@"' probe)
  ( for _ in $(seq 1 600); do app=$(pgrep -nx otzaria) && break; sleep 0.1; done
    moved=" "
    while [ -n "${app:-}" ] && [ -d "/proc/$app" ]; do
      for t in /proc/"$app"/task/*; do tid=${t##*/}
        case "$moved" in *" $tid "*) continue ;; esac
        case "$(cat "$t/comm" 2>/dev/null)" in io.flutter.ras*|llvmpipe-*)
          echo "$tid" > /sys/fs/cgroup/cpu/action_probe_gpu/tasks 2>/dev/null && echo "$tid" > /sys/fs/cgroup/cpuset/action_probe_gpu/tasks 2>/dev/null && moved="$moved$tid " ;; esac
      done; sleep 1
    done ) &
fi
HOME="$root/home" XDG_DATA_HOME="$root/home/.local/share" LEDGER_DIR="$out/ledger" \
  dbus-run-session -- "${prefix[@]}" "$bin/otzaria" > "$out/app.log" 2>&1 &
apid=$!
# wait for REVEAL then secs
t0=$(date +%s)
while ! grep -qs REVEAL "$out"/ledger/app-*-main.tsv 2>/dev/null; do sleep 0.5; [ $(( $(date +%s) - t0 )) -gt 240 ] && break; done
echo "reveal after $(( $(date +%s) - t0 )) s"
sleep "$secs"
pkill -TERM -x otzaria; sleep 3; pkill -KILL -x otzaria
kill $apid $xpid 2>/dev/null; wait 2>/dev/null
echo done
