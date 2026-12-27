claim: qa-re8320 by worker 00-F at 2026-12-27T10:50:34Z
instructions: WORKER.md + QA.md for prbody/re8320-fix (branch perf/reader-loads-load-reader @ f79101fab, PR #8320)
wip: none
next: review 7eb8b8191 (fixture) + f79101fab (focus on TickerMode), verify 7323 tests fail without fix, own checks of focus on show, run test/tabs test/text_book
done so far:
- #7323 tests: fail without f79101fab (2 [E]), all 22 pass with it
- reviewed 7eb8b8191 fixture: release still exercised (content>=2000, loaded lines outside window); flags now consistent like the app
running: flutter test -j 1 test/tabs test/text_book in /tmp/m8320 (branch merged with dev e34af2750, commit aac6bf36c) and /tmp/dev8320 (dev), logs /tmp/m8320.log /tmp/dev8320.log
heartbeat: 2026-12-27T10:53:49Z
heartbeat: 2026-12-27T11:14:43Z (suites running; format/analyze/ui_lint clean; PR merge-tree checked on dev e34af2750)
heartbeat: 2026-12-27T11:33:45Z (suites near end)
done: prbody/re8320-qa b934c14 (READY) 2026-12-27T11:34:14Z
