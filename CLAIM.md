claim: fix-err8631 by worker 00-A at 2026-12-31T18:07:07Z
instructions: FIX.md + notes/dec31.md section err8631
plan: failing test (report from a commentary selection in daf view), fix onReportError to send the commentary book + its line
next: setup, read daf_selection_actions.dart
heartbeat: 2026-12-31T18:10:38Z
done so far: root cause: contextMenu onReportError always sends the main book (state) + main line, also when the selection's verified sources are all of a commentary (DafCoveredTextSource with another bookId). Fix in progress on /home/user/e31 (branch fix/daf-report-commentary-8631 from upstream/dev 7c7efc06c): dafReportTarget() + reportError() loads the commentary TextBook by verified id + its raw line, hides the entry when no certain book/line.
next: tests (existing file: entry hidden for an unlinked selection; new file daf_report_target_test.dart), commit test then fix, related tests branch vs base, prbody
heartbeat: 2026-12-31T18:17:06Z
wip: branch fix/daf-report-commentary-8631 f94749ebe (test 94bf580d0 + fix) pushed
done so far: new tests pass on branch (41/41 in the two files); on dev: daf_selection_actions_test 36 pass 1 fail (the new one), daf_report_target_test does not compile (new API)
running: flutter test -j 2 test/tzurat_hadaf on branch (/home/user/e31, log /root/logs/e31-branch.log) and dev (/home/user/base31, log /root/logs/e31-base.log)
next: analyze/format/ui_lint, merge-tree open PRs touching daf_selection_actions.dart, prbody
done: prbody/err8631-fix a1238e6e9 branch fix/daf-report-commentary-8631 @ 15592cb50
