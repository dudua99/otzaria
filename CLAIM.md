claim: fix-7976c
start: 2026-12-22T16:59Z worker 99-U10
instructions: WORKER.md + FIX.md + notes/impl22.md (7976c) + notes/in/7976.md
wip: wip/fix-7976c 571617666
done so far:
- contract (packages/otzaria_report_contract LinkTargetReportData) requires nonblank proposed_target; website shares the fixture -> no server change wanted.
- design: 3-way AppSegmentedControl in RegularReportTab link fields (notALink / wrongTarget / correctTarget). For the first two a fixed Hebrew description (ReportMessages.linkProblem*) goes into proposed_target; target field shown only for correctTarget; choice saved in draft form 'linkProblem'. ARB + catalogs regenerated.
- commits cfb515ecd (tests, test/reports/link_target_report_dialog_test.dart) + 571617666 (fix) pushed to wip.
next: test file branch vs base (/tmp/w/*_t.log), related suites, ui_lint, shots, prbody
heartbeat: 2026-12-22T17:04:45Z
