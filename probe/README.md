load-startup2 local probe (never on an app branch).
- app-hooks.diff + startup_probe.dart (copy to lib/): zone timer of each load on the main isolate -> $PROBE_OUT json; PROBE_SKIP=acr,ara | fonts skips that warm-up (same binary).
- build: flutter 3.50.1 stock, tool/perf_probe/setup_linux_probe_env.sh + fetch_real_library.sh (perf/action-probe-btn), prepare_native_build_dependencies.py --mode profile, flutter build linux --profile
- run_one.sh <out> normal|weak none|acr,ara|fonts [secs]; mem.py = VM service getAllocationProfile(gc=true) heap + classes > 200 KB
- batch.sh runs everything into /home/user/probe/runs
