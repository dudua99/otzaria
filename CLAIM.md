claim: fix-btn-idle
worker: 99-U9 (session 06:03Z)
started: 2026-12-24T07:33:34Z
instructions: WORKER.md + notes/round24.md + notes/btn.md + notes/btn-areas.md (btn-idle)
wip: wip/fix-btn-idle (none yet)
plan: this session has ~70 min left: static inventory of every idle start point (IDLE-INVENTORY.tsv) to wip, then interrupted: for a session that can build the real Linux app.
wip: wip/fix-btn-idle 6fe93016a
done so far:
- static inventory of every Timer.periodic (27 sites) + deferred start-ups (main.dart:769-993) + watchers/animations: wip/fix-btn-idle:IDLE-INVENTORY.tsv (dev 4d8293300). No repeating animation, caret blink already bounded.
- candidates (not measured yet): #1 SessionContextSnapshot every 3 s forever incl. hidden (capture+jsonEncode on UI isolate, 1200/h; palmoni5/ypl crash-report area); #2 three ReportQueueFlush timers every 5 min reading an empty queue; #3 attached find-ref worker isolate kept alive with a 30 s timer (RSS).
interrupted: 2026-12-24T07:34:44Z session time budget (3 h) ends; nothing measured on a real app yet (needs the Linux build of notes/linuxshots/SHOTS.md + the weak profile of notes/btn-harness.md).
next: build the real Linux app (SHOTS.md §1) or use prbody/btn-harness-fix when ready; measure CPU ms per tick of #1 (_defaultCapture+jsonEncode) on weak, /proc idle CPU over 10 min (text book open, hidden, second window), the empty flush of #2, RSS of #3; timeline of the first 60 s for the deferred warm-ups (webview prewarm main.dart:825, book-order 997, cache warm-ups 1416). Then fix the worst ≤3 per notes/btn.md §3/§5.
takeover: 2026-12-24T07:39:06Z from 1441a135d0e342a236cbf3fb69d85781c12c0616 by 99-U8 (session 07:05Z; has Linux build env (SHOTS.md §1 done, WPE ok) + library v44 at ~/.local/share/otzaria/books)
next: fetch wip/fix-btn-idle, profile build of dev, measure idle CPU per thread via /proc + local timing counters for candidates #1-#3
heartbeat 2026-12-24T07:41:03Z: building profile Linux app of dev 4d8293300 (scratch build_profile.sh = SHOTS.md env + 'flutter build linux --profile'); probe = idle_probe.py (per-thread CPU from /proc per phase: launch 60s, idle 600s, hidden 300s). Both will be pushed to wip.
heartbeat 2026-12-24T07:52:47Z: dev profile idle probe running (launch 60s: 15.3 s CPU, mostly llvmpipe raster). next: instrumented build (local QA-IDLE-PROBE zone timer hook) + same probe
heartbeat 2026-12-24T08:07:38Z: wip: wip/fix-btn-idle 7c8fa7c (measure/idle_probe.py + idle_dev.json). done so far: idle visible 0.46% core (mostly ~1 frame/4 s software raster), hidden 0.057%. next: debug build with local scheduleFrame-stack logging to find who repaints at idle; zone hook timing of all timers (local only).
heartbeat 2026-12-24T08:15:13Z: instrumented profile build (local, frames+timer hooks) then 10-min idle; debug run showed 1 Flutter frame in 180 s idle (tour live tip, by design)
done: prbody/btn-idle-fix 2d9b5db (SCOUT DONE) 2026-12-24T08:30:21Z
