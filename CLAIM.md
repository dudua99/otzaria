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
heartbeat: 2026-12-22T17:18:14Z
wip: wip/fix-7976c-v2 da860ab4e8 (history rebuilt: test commit 8f636018fa now scrolls the choice into view; wip/fix-7976c is obsolete)
done so far: new tests 4/4 pass on branch (3 fail on dev); ui_lint 0 new; analyze/format clean. Real shots: separate agent -> qa-shots/7976c-real + prbody/7976c-shots.
running: related suite (30 files in /tmp/w/related.txt = importers of error_report_dialog/report_messages/l10n) branch then base (worktree /home/user/base7976)
next: counts, conflicts vs open PRs, push branch feat/link-report-no-target-7976, prbody/7976c-fix
heartbeat: 2026-12-22T17:24:47Z wip/fix-7976c-v3 718d09e23e (en label shortened to 'Correct target' for the 16-char segmented test). base suite 628/4fail (the 4 new). final branch suite running -> /tmp/w/suite_branch2.log. next: push feat/link-report-no-target-7976 + prbody/7976c-fix; shots agent running
done: prbody/7976c-fix a99d3e35599d0296f8f78fa24ecde0b4be5a0ac2 2026-12-22T17:35:31Z
