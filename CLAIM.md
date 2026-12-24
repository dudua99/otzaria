claim qa2-btn-click300 2026-12-24T14:25:55Z worker 99-U9
instructions: QA.md + notes/btn-click300-qa.md (COORDINATOR 16:05 + qa2 16:25) + notes/btn.md section 0
branch: perf/first-click-now-btn-click300 @ 555e568ae
wip: wip/qa2-btn-click300 (not yet)
next: read code at 555e568ae, timestamps refactor of FirstTapNow + tests
2026-12-24T14:34:08Z progress: points 1-4 done on wip/qa2-btn-click300 @ f445797df (= 555e568ae + c6d66a4b1 tests [3 of the 5 new fail on 555e568ae: busy 400ms, slow press, bounce] + f445797df FirstTapNow by event times: Listener onPointerDown, gap = down2 - up1 <= 300 + busy (busy = onTap start → end of its frame), bounce down2-down1 < 40 = same click (ignored), waiting clicks keep a timer (like dev). Events without time stamp (synthetic: tests) are timed on arrival with GestureBinding.samplingClock (fake-time aware in tests) — that keeps all existing tests that use tester.tap).
 NOT pushed to perf/first-click-now-btn-click300 yet (point 5 not done). File grew +54 lines (coordinator wanted shorter) — trim if possible.
 running: related suites (test files importing library_browser/grid_items/first_tap_now) branch vs 555e568ae.
next: point 5 (xdotool real double clicks, weak 200 + normal 100, dev vs branch) — NOTE: in this container the probe's --cpu weak launch exits after 2 s (both dev and branch builds), so weak may need another container; then push to the branch, prbody/btn-click300-qa2 (BODY from prbody/btn-click300-qa).
2026-12-24T14:46:33Z wip/qa2-btn-click300 @ 631751877: busy = onTap sync work + the frame it caused (no idle before the frame); library test 'שתי לחיצות איטיות' now 1 s apart (300+busy rule). running: xdotool 50 real double clicks normal dev (upstream/dev cd5783445) vs branch (631751877) with wip/qa-btn-click300 harness (/tmp/w/xdo/run.sh)
