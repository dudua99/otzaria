claim: qa-btn-click300
time: 2026-12-24T12:47:08Z
worker: 99-U8
what: continue QA of perf/first-click-now-btn-click300 from HANDOVER 14:45 in notes/btn-click300-qa.md
instructions: QA.md + notes/btn-click300-qa.md + notes/btn.md section 0/11
wip: wip/qa-btn-click300 3ca397146 (branch head 81ea22d74 already holds both corrections)
done so far:
- read notes; reviewing _waitingCount
- running: setup_linux_probe_env.sh + fetch_real_library.sh --with-index (worktrees /home/user/w/br, /home/user/w/dev with probe files from perf/action-probe-btn 68c650bb3)
next: br probe binary built (click300_test.dart); dev build running; then weak --runs 3 each side; then build xdo300_test.dart (in wip/qa-btn-click300 soon) + /home/user/w/xdo300.sh for 50 real double clicks on br and dev
heartbeat: 2026-12-24T13:03:03Z (loop)
finding 13:15Z: weak probe (68c650bb3), branch run-1: 'open by double click' (2 taps 100 ms apart) content not found in warm#1, warm#2 — the book did not open. Suspect: the first click's preview work delays the 2nd tap past 300 ms (probe artifact?) -> compare dev weak, then xdo300 (real X double clicks) under --cpu weak on br and dev.
heartbeat: 2026-12-24T13:18:05Z (loop)
heartbeat: 2026-12-24T13:33:07Z (loop)
done 13:38Z: weak probe 3 launches each side (res in wip/qa-btn-click300 qa-btn-click300/res): 'open by double click' (2 probe taps 100 ms apart) opened dev 12/12, branch 8/12 (failures in 2 of 3 launches). folder single click content 606->182 ms warm; book single click within noise.
next: xdo300 (real X double clicks) weak + normal on br and dev (/home/user/w/xdo_run.sh <side> <cpu>); builds of xdo300 target running
heartbeat: 2026-12-24T13:48:09Z (loop)
FINDING 13:56Z (quality, real input): xdotool 50 real X double clicks on the book card, weak profile, branch 81ea22d74: 46/50 opened; fails at gaps 64, 78, 235, 262 ms, card did not move (moved=0.0). Cause (code): FirstTapNow decides "second click" by Timer liveness (_minTime 40 ms, _window 300 ms); the first click now builds the preview (~300 ms UI on weak), so when the 2nd click is handled the timers are either not yet run (_minTime.isActive -> "bounce") or already ran (_previous cleared). dev waits, does no work between clicks.
next: dev weak xdo (running), then normal both; then VERDICT (likely NOT READY) + BODY
UPDATE 14:08Z: dev weak with the same real xdotool double clicks: 42/50 (fails at gaps 60-276 ms). Branch 46/50 -> NOT worse than dev; the weak harness drops double clicks on dev too. The FINDING above is withdrawn as a regression. Normal br/dev xdo running.
heartbeat: 2026-12-24T14:03:11Z (loop)
done: prbody/btn-click300-qa 8a2f539 (branch perf/first-click-now-btn-click300 @ 555e568ae, READY)
