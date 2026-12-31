#!/usr/bin/env bash
# The action probe runner (Linux). Builds a scenario once in profile mode and
# launches it --runs times on the real library (or the synthetic one), on Xvfb,
# Hebrew UI, 1280x800, with the CPU profile asked for. Appends one TSV row per
# measured action sample to --out. See tool/perf_probe/ACTION_PROBE.md.
#
#   tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/examples_test.dart \
#       --cpu weak|normal --data real|synthetic --runs 5 --out out.tsv \
#       [--warm 3] [--idle 60] [--count-builds] [--only 'a,b'] [--no-build]
#       [--raster-in-quota]
#       [--library-cache ~/.cache/otzaria-real-library] [--release v44-20261218123905]
set -euo pipefail

repo="$(cd "$(dirname "$0")/../.." && pwd)"
scenario=integration_test/action_probe/examples_test.dart
cpu=normal
data=real
runs=5
warm=3
idle=0
count_builds=0
only=""
build=1
raster_in_quota=0
out=""
cache="${HOME}/.cache/otzaria-real-library"
release=v44-20261218123905
while [ $# -gt 0 ]; do
  case "$1" in
    --scenario) scenario="$2"; shift 2 ;;
    --cpu) cpu="$2"; shift 2 ;;
    --data) data="$2"; shift 2 ;;
    --runs) runs="$2"; shift 2 ;;
    --warm) warm="$2"; shift 2 ;;
    --idle) idle="$2"; shift 2 ;;
    --count-builds) count_builds=1; shift ;;
    --only) only="$2"; shift 2 ;;
    --no-build) build=0; shift ;;
    --raster-in-quota) raster_in_quota=1; shift ;;
    --out) out="$2"; shift 2 ;;
    --library-cache) cache="$2"; shift 2 ;;
    --release) release="$2"; shift 2 ;;
    *) echo "unknown argument: $1" >&2; exit 2 ;;
  esac
done
[ -n "$out" ] || { echo "--out is required" >&2; exit 2; }
case "$cpu" in weak|normal) ;; *) echo "--cpu weak|normal" >&2; exit 2 ;; esac
case "$data" in real|synthetic) ;; *) echo "--data real|synthetic" >&2; exit 2 ;; esac
out="$(realpath -m "$out")"
work="${out%.tsv}.work"
mkdir -p "$work"

[ -f /opt/otzaria-probe-env.sh ] && . /opt/otzaria-probe-env.sh
command -v flutter >/dev/null || export PATH="$HOME/flutter/bin:$PATH"
unset RUST_BACKTRACE RUST_LIB_BACKTRACE
export LANG=he_IL.UTF-8 LC_ALL=he_IL.UTF-8 LANGUAGE=he
binary="$repo/build/linux/x64/profile/bundle/otzaria"

# ---- build once (skipped when the same scenario and source are already built)
stamp="$repo/build/linux/x64/profile/action_probe.stamp"
# Untracked files count too: the probe and its scenarios are usually untracked in
# the worktree of the unit that measures, and an edit there must rebuild.
want_stamp="$scenario $(git -C "$repo" rev-parse HEAD) $(
  {
    git -C "$repo" diff HEAD
    git -C "$repo" ls-files -z --others --exclude-standard -- lib integration_test tool assets |
      (cd "$repo" && xargs -0 -r sha256sum)
  } | sha256sum | cut -c1-16
)"
if [ "$build" = 1 ] && { [ ! -x "$binary" ] || [ "$(cat "$stamp" 2>/dev/null)" != "$want_stamp" ]; }; then
  (cd "$repo" && flutter build linux --profile --no-pub --target="$scenario" \
     --dart-define=SENTRY_DSN= \
     --dart-define=INTEGRATION_TEST_SHOULD_REPORT_RESULTS_TO_NATIVE=false) > "$work/build.log" 2>&1 \
    || { tail -30 "$work/build.log" >&2; exit 1; }
  echo "$want_stamp" > "$stamp"
fi
[ -x "$binary" ] || { echo "no profile binary: $binary" >&2; exit 1; }

# ---- data
if [ "$data" = real ]; then
  "$repo/tool/perf_probe/fetch_real_library.sh" --release "$release" --cache "$cache" \
    $( [ -d "$cache/$release/index" ] && echo --with-index ) >/dev/null
  lib="$cache/$release"
fi

# ---- display
if [ -z "${DISPLAY:-}" ]; then
  for n in $(seq 90 120); do [ -e "/tmp/.X11-unix/X$n" ] || break; done
  Xvfb ":$n" -screen 0 1280x800x24 -nolisten tcp >/dev/null 2>&1 &
  xvfb_pid=$!
  export DISPLAY=":$n"
  sleep 1
  dbus-launch --exit-with-session openbox >/dev/null 2>&1 &
  sleep 1
  trap 'kill $xvfb_pid 2>/dev/null || true' EXIT
fi

# ---- CPU profile
# weak = one core, 40% of it, 4 GB (cgroup v1 or v2); fallback taskset + cpulimit.
weak_method="none"
launch_prefix=()
if [ "$cpu" = weak ]; then
  if [ -w /sys/fs/cgroup/cpu ] && mkdir -p /sys/fs/cgroup/cpu/action_probe_weak 2>/dev/null; then
    echo 100000 > /sys/fs/cgroup/cpu/action_probe_weak/cpu.cfs_period_us
    echo 40000 > /sys/fs/cgroup/cpu/action_probe_weak/cpu.cfs_quota_us
    mkdir -p /sys/fs/cgroup/cpuset/action_probe_weak /sys/fs/cgroup/memory/action_probe_weak
    echo 0 > /sys/fs/cgroup/cpuset/action_probe_weak/cpuset.cpus
    cat /sys/fs/cgroup/cpuset/cpuset.mems > /sys/fs/cgroup/cpuset/action_probe_weak/cpuset.mems
    echo 4G > /sys/fs/cgroup/memory/action_probe_weak/memory.limit_in_bytes
    weak_method="cgroup-v1 cpu.cfs_quota_us=40000/100000 cpuset=0 memory=4G"
    launch_prefix=(bash -c 'for c in cpu cpuset memory; do echo $$ > /sys/fs/cgroup/$c/action_probe_weak/cgroup.procs; done; exec "$@"' probe)
    # There is no GPU here: Flutter's raster thread draws every frame with Mesa's
    # software rasterizer. Inside the 40% quota that drawing uses up the quota,
    # the whole cgroup is throttled, and the GTK main thread - which also runs
    # the UI isolate - waits in FlView's draw for the raster thread's frame
    # mutex: 0.5-1.3 s "UI blocks" that a real weak PC with a GPU does not have
    # (notes/btn-stall.md in cloud-notes). So the raster thread (and llvmpipe
    # workers, if any) is moved to its own cgroup without a quota, on the other
    # cores: the stand-in for the GPU. --raster-in-quota keeps the old setup.
    if [ "$raster_in_quota" = 0 ]; then
      mkdir -p /sys/fs/cgroup/cpu/action_probe_gpu /sys/fs/cgroup/cpuset/action_probe_gpu
      echo -1 > /sys/fs/cgroup/cpu/action_probe_gpu/cpu.cfs_quota_us
      gpu_cpus=$( [ "$(nproc)" -gt 1 ] && echo "1-$(( $(nproc) - 1 ))" || echo 0 )
      echo "$gpu_cpus" > /sys/fs/cgroup/cpuset/action_probe_gpu/cpuset.cpus
      cat /sys/fs/cgroup/cpuset/cpuset.mems > /sys/fs/cgroup/cpuset/action_probe_gpu/cpuset.mems
      # Mesa sizes llvmpipe's worker pool from the CPUs the process may use (one
      # here); give the stand-in GPU the other cores.
      export LP_NUM_THREADS=$(( $(nproc) > 1 ? $(nproc) - 1 : 0 ))
      weak_method="$weak_method; raster thread and LP_NUM_THREADS=$LP_NUM_THREADS llvmpipe workers outside the quota (cpus $gpu_cpus)"
    fi
  elif [ -w /sys/fs/cgroup/cgroup.subtree_control ] && mkdir -p /sys/fs/cgroup/action_probe_weak 2>/dev/null; then
    echo "+cpu +cpuset +memory" > /sys/fs/cgroup/cgroup.subtree_control 2>/dev/null || true
    echo "40000 100000" > /sys/fs/cgroup/action_probe_weak/cpu.max
    echo 0 > /sys/fs/cgroup/action_probe_weak/cpuset.cpus 2>/dev/null || true
    echo 4G > /sys/fs/cgroup/action_probe_weak/memory.max 2>/dev/null || true
    weak_method="cgroup-v2 cpu.max=40000/100000 cpuset=0 memory.max=4G"
    launch_prefix=(bash -c 'echo $$ > /sys/fs/cgroup/action_probe_weak/cgroup.procs; exec "$@"' probe)
  else
    weak_method="taskset -c 0 + cpulimit -l 40 -i (no memory limit)"
    launch_prefix=(cpulimit -l 40 -i -- taskset -c 0)
  fi
fi

{
  echo "scenario=$scenario cpu=$cpu ($weak_method) data=$data release=$release runs=$runs warm=$warm"
  echo "machine: $(nproc) cpus, $(grep -m1 'model name' /proc/cpuinfo | cut -d: -f2), $(free -g | awk '/Mem:/{print $2}') GB"
  echo "commit: $(git -C "$repo" rev-parse HEAD) dirty=$(git -C "$repo" diff --quiet HEAD && echo no || echo yes)"
} > "$work/manifest.txt"
cat "$work/manifest.txt"

# ---- launches
for run in $(seq 1 "$runs"); do
  root="$work/run-$run"
  rm -rf "$root"
  mkdir -p "$root/home"
  data_root="$root/home/.local/share/otzaria"
  mkdir -p "$data_root/books"
  if [ "$data" = real ]; then
    ln -s "$lib/books/seforim.db" "$data_root/books/seforim.db"
    ln -s "$lib/books/lexical.db" "$data_root/books/lexical.db"
    [ -d "$lib/index" ] && ln -s "$lib/index" "$data_root/index"
    touch "$data_root/library_loaded.marker"
  fi
  started=$(date +%s)
  if [ "$cpu" = weak ] && [ "$raster_in_quota" = 0 ] && [ -d /sys/fs/cgroup/cpu/action_probe_gpu ]; then
    # Moves the drawing threads of the app (started below) as soon as they exist.
    (
      for _ in $(seq 1 600); do
        app=$(pgrep -nx otzaria) && break
        sleep 0.1
      done
      moved=" "
      while [ -n "${app:-}" ] && [ -d "/proc/$app" ]; do
        for t in /proc/"$app"/task/*; do
          tid=${t##*/}
          case "$moved" in *" $tid "*) continue ;; esac
          case "$(cat "$t/comm" 2>/dev/null)" in
            io.flutter.ras*|llvmpipe-*)
              echo "$tid" > /sys/fs/cgroup/cpu/action_probe_gpu/tasks 2>/dev/null &&
                echo "$tid" > /sys/fs/cgroup/cpuset/action_probe_gpu/tasks 2>/dev/null &&
                moved="$moved$tid " ;;
          esac
        done
        sleep 1
      done
    ) &
  fi
  set +e
  HOME="$root/home" XDG_DATA_HOME="$root/home/.local/share" \
  ACTION_PROBE_OUT="$out" ACTION_PROBE_WARM="$warm" ACTION_PROBE_IDLE="$idle" \
  ACTION_PROBE_COUNT_BUILDS="$count_builds" ACTION_PROBE_ONLY="$only" \
  ACTION_PROBE_DATA="$data" ACTION_PROBE_DATA_ROOT="$data_root" ACTION_PROBE_RUN="$run" \
  ACTION_PROBE_CPU="$cpu" \
    timeout 45m "${launch_prefix[@]}" "$binary" > "$root/app.log" 2>&1
  rc=$?
  set -e
  echo "run $run: exit $rc after $(( $(date +%s) - started )) s (log $root/app.log)"
  grep '\[action-probe\]' "$root/app.log" | tail -n +1 | sed 's/^/  /' | head -80 || true
  [ -f "$out.idle.json" ] && mv -f "$out.idle.json" "$work/idle-run-$run.json"
  [ $rc -eq 0 ] || echo "  run $run failed" >&2
done
echo "results: $out"
