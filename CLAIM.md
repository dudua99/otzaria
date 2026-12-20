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
