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
