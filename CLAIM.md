claimed: 2027-01-01T16:59:24Z UTC by worker 00-G
what: wincheck0101 — Windows-only rows of prbody/smoke0101-fix TABLE.tsv on windows-latest (tmp/ workflow)
instructions: WORKER.md + FIX.md + notes/jan01.md section wincheck0101

progress 2027-01-01T17:05:30Z:
wip: wip/fix-wincheck0101 b3c4fedb5 (tool/wc0101/*, .github/workflows/tmp_wc0101.yml)
instructions: WORKER.md + FIX.md + notes/jan01.md section wincheck0101
done so far:
- rows "only Windows" of prbody/smoke0101-fix TABLE.tsv: #8516 touch kbd, #8536 minimise, #8464 hang diag, #8485 installer; #8576 skipped (accessibility stop)
- pushed tmp/wc0101-run1 -> Actions run 53170388623 (windows-2025, 110 min limit); results land in tmp/wc0101-out-53170388623
next: wait for the run, read C:\wc files from tmp/wc0101-out-53170388623, write prbody/wincheck0101-fix; tmp branches to delete: tmp/wc0101-run1, tmp/wc0101-out-*
heartbeat: 2027-01-01T17:20:33Z (loop, waiting on run 53170388623)

progress 2027-01-01T17:32:30Z:
wip: wip/fix-wincheck0101 c9c9ce31f
done so far:
- run1 53170388623 -> tmp/wc0101-out-53170388623: #8485 real Inno 6.7.1 routine: FINDING s1 normal swap: all user files moved, yet "User files could not be moved, keeping the library backup" and the whole old library (old seforim.db) stays in .otzaria-books-backup. FPC test on Linux asserts the opposite (probe line 423). Junction/locked/collision/pdf cases behave as designed.
- run1 app driver found no window (fixed in run2); lifecycle test failed only because the release app was still running (single-instance mutex); otzaria.iss compile needs tool/release/fetch_assistant_art.ps1 first
- run2 53172987186 (tmp/wc0101-run2): diag8485 logs per-entry IsManagedLibraryEntry + literal length
next: read tmp/wc0101-out-53172987186; explain the s1 finding; write prbody/wincheck0101-fix; delete tmp/wc0101-run1, -run2, -out-* or list them for manual deletion
heartbeat: 2027-01-01T17:35:35Z (loop, waiting on run 53170388623)
heartbeat: 2027-01-01T17:50:37Z (loop, waiting on run 53170388623)
heartbeat: 2027-01-01T18:05:40Z (loop, waiting on run 53170388623)

progress 2027-01-01T18:06:10Z:
- ROOT CAUSE #8485 finding (real Inno 6.7.1, run2/run3 diag): Inno Lowercase() AND AnsiLowercase() turn Hebrew into '?' ("תלמוד בבלי" -> "????? ????"), so IsManagedLibraryEntry('תלמוד בבלי')=False -> RenameFile into the new books fails (exists) -> AllMoved=False -> whole old library kept as backup. CompareText is Unicode-safe.
- fix B (tool/wc0101/fixB_cleanup.iss: raw Pos first, then Lowercase) proven on real Inno in run4 (53177357698, cancelled after the Inno step): s1 backup removed, all user files kept; s5/s6/s7 as designed
- run3 53176739274 running: fixed app driver (#8536/#8464/#8516)
next: proposal branch wip/wincheck-8485 (FPC probe emulates Inno Lowercase -> failing test, then fix); read run3 drive results; write prbody/wincheck0101-fix
heartbeat: 2027-01-01T18:20:43Z (loop, waiting on run 53170388623)

progress 2027-01-01T18:21:37Z: proposal branch wip/wincheck-8485 c7917c2c2 (failing FPC test emulating Inno Lowercase: dev 59 pass/13 fail -> fix 72/72; test/installer +571 ~23 -3 same as dev). run3 drive: #8536 5 rounds ok; #8464 menu 17s no false AppHang, suspend without pending input = no hang (expected); run3 lifecycle fail caused by my UIA (SemanticsHandle). run5 53179766367: hang with pending input. next: read tmp/wc0101-out-53179766367, write prbody.
heartbeat: 2027-01-01T18:35:45Z (loop, waiting on run 53170388623)

done: prbody/wincheck0101-fix f6bf084c9 (2027-01-01T18:49:56Z)
