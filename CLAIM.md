claim: fix-flaky30
started: 2026-12-30T13:25:53Z
worker: 99-U8
instructions: WORKER.md + notes/pal30.md section flaky30 + FIX.md
next: branch test/flaky-3012 from upstream/dev, fix settle() in printing_screen_divine_names_test + pumpFormatUntil in find_ref_format_safety_test, prove 20x under stress
progress 2026-12-30T13:39:15Z: branch test/flaky-3012 @ 6c68133b7 (2 commits); dev under stress-ng 4 cpu 20/20 pass (not reproduced); next: harsh load (taskset one core + stress on it) before/after
interrupted: 2026-12-30T13:45:23Z worker time budget (3 h) reached; nothing broken
wip: wip/fix-flaky30 551e202fd (branch commits + flaky30-data/)
done so far:
- branch test/flaky-3012 @ 6c68133b7 on upstream/dev fda3fbe5c, 2 commits:
  ce735eb94 pumpFormatUntil (test/find_ref/helpers/find_ref_format_harness.dart): bound = 20 s real time (Stopwatch) instead of 100 rounds
  6c68133b7 printing_screen_divine_names_test: settle(until:) waits for the asserted line AND PrintLayoutQueue.idle == null (bound 20 s real); negative check (printed isEmpty before spans) keeps the fixed 40 rounds
- FOUND: waiting only for the line made test 2 hang: test 1 left a layout in the static PrintLayoutQueue inside its finished FakeAsync zone -> blocks the next test. Hence the idle condition (same trap as noted in printing_screen_export_profile_test.dart _settlePrinting)
- proof find_ref: flaky30-data/slow_reader_test.dart (reader answers after 1.5 s = 150 rounds) -> dev FAILS 'הפעולה לא הסתיימה בגבול ההמתנה', branch passes
- dev under stress-ng --cpu 4: 20/20 pass (not reproduced); harsh (taskset -c 0 + stress-ng --cpu 4 --taskset 0): 2/2 pass on dev before stop (~2 min/run)
- test/printing + test/find_ref on branch: 1854 passed, 6 skipped, 0 failed (-j 2)
next: (1) a deterministic proof for printing on dev (e.g. slow real work inside runAsync window) or the harsh 20-run before/after: flaky30-data/harsh.sh <worktree> <out> 20; (2) analyze/format clean already; (3) BODY/VERDICT prbody/flaky30-fix (goes into the ONE test PR, Refs #5216 style)
takeover: 2026-12-30T14:59:55Z from 089e057c0 by worker 99-U8 (new run)
heartbeat 2026-12-30T15:02:31Z
done (takeover run): deterministic proof printing: loader answers after 1.5 s real time (Zone.root delay) -> dev fda3fbe5c 3/4 FAIL (switch row missing / line missing), branch 6c68133b7 4/4 pass. merge-tree vs upstream/dev clean, no dev change in the touched files.
running: branch 20x under stress-ng --cpu nproc (/tmp/fl/loop_br.sh), re-run: same script
next: BODY/VERDICT prbody/flaky30-fix
heartbeat 2026-12-30T15:15:55Z stress loop 20/20
done: prbody/flaky30-fix 7ef76a4c2 (branch test/flaky-3012 @ 6c68133b7) 2026-12-30T15:29:53Z
