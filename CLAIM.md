claim: fix-flaky29c
started: 2026-12-29T15:08:40Z
worker: U9 (99-U9)
instructions: FIX.md + QUEUE line flaky29c
next: reproduce the hang of link_target_report_dialog_test
heartbeat: 2026-12-29T15:52:45Z
wip: fix/flaky-link-target-report-29c e5f352325
done so far:
- root cause: preview-opened report not in pendingReports; its draft write continuation stays in fake zone; tearDown flushWrites waits forever (reproduced with 3s write delay -> first test hangs forever)
- test 4c2f1512c fails on dev (revision 0 vs 1, no hang), fix passes, all preview tests pass with 3s write delay
next: run test/reports branch+base, 20 repeats under load, prbody
heartbeat: 2026-12-29T16:04:30Z repeats running (/tmp/w/fl/rep2.sh 12), BODY/VERDICT drafted
done: prbody/flaky29c-fix 23b9bcb44 (branch fix/flaky-link-target-report-29c e5f352325)
