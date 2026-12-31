claim idle32 by worker 00-B at 2026-12-31T16:32:54Z
instructions: WORKER.md + notes/dec31.md sections speed31 + idle32 + notes/round29.md perf29 rules; earlier: prbody/perf29-idle-fix, prbody/btn-idle-fix
wip: wip/fix-idle32 (not yet)
done so far: -
next: read perf29-idle / btn-idle results + harness, measure idle on current dev
heartbeat: 2026-12-31T16:35:50Z setting up env (apt, lib v44 /root/lib44, WPE SDK); static diff bcaafd11b..dev: no new periodic timers in lib
heartbeat: 2026-12-31T16:41:08Z
wip: wip/fix-idle32 73d23fb (harness: measure/run_idle2.sh, make_session2.py, NOTES.md)
done so far: env ready (WPE, lib v44 verified), plain profile build of dev 7c7efc06c OK
running: instrumented build (/root/winstr), then scenarios book/pdf/search/two (launch:60,idle:300,hidden:300) on both builds
next: measure, push results/*.json to wip
heartbeat: 2026-12-31T16:57:27Z measuring (/root/measure/all.sh, ~70 min, re-run: measure/run_idle2.sh per scenario). Note: set_pref must run with HOME=/root, else auto-index runs during idle (first attempt invalid: 169% CPU from indexing).
heartbeat: 2026-12-31T17:14:21Z book+pdf measured (instr): idle 0.21%/0.25% of a core, 3 frames/5min, hidden 0.04%/0.03%. search+two running, then plain builds
done: prbody/idle32-fix 7e616f2d9 (2026-12-31T17:31:45Z)
