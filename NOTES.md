# start33 (worker 00-C, 31.12) — WIP
Base: upstream/dev 7c7efc06c. Linux RELEASE build, Xvfb 1400x900, openbox, library v44 (fetch_real_library.sh from perf/action-probe-btn), no index.
Probe (LOCAL ONLY, never in an app branch): probe/apply.py + probe/startup_probe.dart -> zone-timed every _runDeferred* and warm-up in main.dart, marks REVEAL / FIRST_FRAME / LOAD_LIBRARY, StartupTimeline json at reveal.
Runs: probe/run_start.sh <bundle> <out> cold|warm 5  (taskset -c 0 = one core; cold = drop_caches; same home.base restored every run).
