claim: fix-7827
claimed: 2026-12-20T11:41:46Z by worker 99-U1
will do: fix #7827 per FIX.md + notes/7827-input.md (Biur Halacha companion pane opens at siman 1)
instructions: FIX.md + notes/7827-input.md
wip: wip/fix-7827 (none yet)
done so far:
- claimed
next: read notes, reproduce, find regression commit
heartbeat: 2026-12-20T11:59:37Z
done so far:
- Flutter 3.50.1 + v41 library DB set up; diag widget test (ReadingScreen + real DB, MB 3860 at line 6000 + BH 3859) shows BH DOES align (line 2104) on a fresh open, also with companion loading late and with initialReadingAnchor
next: test hypothesis: OpenOrFocusTab on an existing MB+BH tab while BH pane was active -> MB navigates before role swap, new sync alignNow:false records the new line -> BH never aligns until MB scrolls
heartbeat: 2026-12-20T12:12:47Z
wip: wip/fix-7827 4e2eed485
done so far:
- ROOT CAUSE: baseLinksNear looks only BACK; MB opened at a siman HEADING line -> previous siman last seif -> BH null (stays line 0 = siman א) or previous siman. Not 13ed4e4d8. Look-back from 2fad11f7d.
- test 77c193ce7 fails on dev (0 / 30 vs 70); fix 4e2eed485 (stop at heading, go forward through the section); companion tests 78 pass
- census v41 697 simanim: dev 0 correct/276 wrong/421 stay; fix 507/524 correct, 0 wrong
next: verify census on final code, run related suites branch+base, ui_lint, merge-tree vs open PRs, write prbody
done: prbody/7827-fix 37fdb092d (2026-12-20T12:26:11Z); branch fix/companion-initial-align-7827 @ 4e2eed485
