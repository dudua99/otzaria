claim: 2026-12-27T12:54:53Z fix-load-startup2 by worker 00-W5
instructions: WORKER.md + notes/round24.md + QUEUE row load-startup2 + prbody/load-rest-fix:NEXT.md
wip: wip/fix-load-startup2 (none yet)
next: read QUEUE row and NEXT.md items 7,9,6
progress 2026-12-27T12:57:35Z:
done so far:
- code read on dev e34af2750: tz init = main.dart:1027 _initializeTimeZonesOnly (sync, inside _initializeProcessSingletons, before reveal); fonts = main.dart:1441 -> app_fonts.dart:421 (scan in compute isolate); dicts = main.dart:1421 DictionaryLookupRepository.ensureLoaded (rootBundle.loadString + compute).
- env: flutter 3.50.1 from storage.googleapis.com, tool/perf_probe/setup_linux_probe_env.sh + fetch_real_library.sh from perf/action-probe-btn (worktree /home/user/probe/tool-src)
plan: local probe (never committed): zone that sums the sync time of every callback of each load on the main isolate; VM service getRetainedSize / heap diff with env PROBE_SKIP_{DICT,FONTS}; 5 runs normal + 5 weak (run_ledger.sh cgroup style)
next: finish env, build profile with probe
progress 2026-12-27T13:11:18Z:
wip: wip/fix-load-startup2 b1f69941d (probe/ = README, app-hooks.diff, run_one.sh, mem.py, batch.sh)
done so far: profile build with probe at /home/user/build (dev e34af2750 + probe); trial normal run: tz 4.3 ms sync main isolate; dict acr 0.7 ms + ara 1.5 ms + laaz 20 ms sync; fonts 0.5 ms sync; heap after GC 139-143 MB. getRetainedSize not in this VM -> heap diff with PROBE_SKIP.
running: probe/batch.sh (5x normal none/acr,ara/fonts + 5x weak none), ~35 min, log /home/user/probe/batch.log
next: analyse runs/*/probe.json + mem.json; decide per thresholds (25 ms weak UI / 20 MB kept)
heartbeat: 2026-12-27T13:15:55Z (loop)
done: prbody/load-startup2-fix 2d6e16f (SCOUT DONE, all three below the rule) 2026-12-27T13:30:31Z
