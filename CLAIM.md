claimed: 2026-12-18T13:19:53Z by worker 00-C
item: 7494 bug (fullscreen side pane cut at top / under nav rail) per FIX.md + QUEUE line
wip: wip/fix-7494 (none yet)
instructions: FIX.md + QUEUE line 7494 (+ notes/7494*.md if any)
next: setup flutter, read issue input, reproduce
2026-12-18T13:24:55Z progress:
done so far:
- issue reread via search API (comments API + issue page blocked); reporter answer known only from QUEUE line.
- previous round prbody/7494s16-fix: NOT READY NEEDS REPORT.
- code read: AppTopBarLayout overlay (body at y=0, 8px reveal strip), PdfBookScreen NavSidePanel inside body; window_manager 181407ed SetFullScreen + WM_NCCALCSIZE (fullscreen: frameless->adjustNCCALCSIZE, maximized-before -> client=window=monitor).
next: Linux real-app build per notes/linuxshots/SHOTS.md, capture fullscreen PDF + text book with side pane open (dev), log geometry of pane header vs window top.
2026-12-18T13:30:01Z running: Linux real-app build + integration_test/shots_7494_test.dart (local only; logs /root/w/run_before.log) on upstream/dev a30fecf4d. env per SHOTS.md done (WPE+lunar libs, lib v41 DB).
heartbeat: 2026-12-18T13:45:03Z (loop)
2026-12-18T13:48:49Z done: prbody/7494-fix d97944b2b (NOT READY: no Flutter layout defect in fullscreen; Windows check needed) shots qa-shots/7494-real be0daa0b5
