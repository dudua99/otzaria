claim fix-perf29-idle
started: 2026-12-29T15:45:40Z
worker: 99-U8
next: setup
interrupted: 2026-12-29T15:46:23Z released by 99-U8 seconds after claiming (took qa-crash8447 instead, issue rows first). No work done. Free to take immediately.

takeover: 2026-12-29T20:35:59Z from 908d362b1d30e282032e0a65bcff6ff8eabb1cfe (worker U10)
instructions: notes/round29.md (perf29 rules + section perf29-idle) + FIX.md
next: read round29.md, setup
wip: wip/fix-perf29-idle (none yet)
done so far:
- env ready (setup_linux_probe_env.sh), library v44 at ~/.cache/otzaria-real-library
- static: new search engine otzaria_search (pure Dart) has no watcher -> tantivy 2 wakeups/s of btn-idle gone
next: profile build of dev bcaafd11b running (/tmp/w/build.sh); then idle_probe.py (wip/fix-btn-idle measure/) with 15 restored tabs, phases launch:60,idle:600,hidden:300
heartbeat: 2026-12-29T20:51:31Z (loop U10)
heartbeat: 2026-12-29T21:06:34Z (loop U10)
- 21:08:57 dev bcaafd11b idle visible 600 s: 1.44 s CPU (0.24%), render 1.17 s, UI 0.17 s/654 wakeups, sentry-http 600, tantivy-warm-gc 600 (engine page warmer, ReloadPolicy::Manual), dart:io 452. results in wip/fix-perf29-idle results/dev1.out.txt
next: hidden phase, then instrumented run (/tmp/w/bundle-instr, measure/apply.sh) to attribute UI wakeups + frames
heartbeat: 2026-12-29T21:21:36Z (loop U10)

done: prbody/perf29-idle-fix 86a1a0042391756260b30e3d76bf704f28c35175 2026-12-29T21:33:45Z (SCOUT DONE)
