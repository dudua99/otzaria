claim: 2027-01-01T19:53:03Z worker 00-A
instructions: WORKER.md + notes/jan01.md sections firstup0101 + firstup0101b (+ prbody/firstup0101-fix)
plan: real app (Linux) on a data folder made by 0.9.98.3 with personal books, attached library, PDF with notes, smart search vectors, two windows, Hebrew data path; then dev on it
done so far: -
next: read prbody/firstup0101-fix + wip/firstup-*
2027-01-01T19:58:00Z progress:
- env: Flutter 3.47.7 (/opt/f3.47.7) + 3.50.4, WPE old/new, library v41 db verified, qa491 model+vectors downloading to /work/sem
- worktrees /work/old (0.9.98.3+809), /work/new (dev 0f5df3b1c)
- plan HOME=/work/בית (Hebrew data root), personal folder with Hebrew path (txt + pdf), attached fixture db, notes on pdf, semantic staged import, second window
next: build old linux debug (running), write harness integration_test/fu2_test.dart
2027-01-01T20:17:42Z progress:
- wip: wip/fix-firstup0101b 0cac362
- create on 0.9.98.3 done (log-create.txt): personal folder Hebrew path (2 txt + pdf), attached db, 4 notes incl PDF, 2 bookmarks, 4 tabs, qa491 vectors ready (hybrid search 131), errors.txt empty during run
- real app bundles in /work/app-old, /work/app-new (flutter test overwrites build bundle)
next: win.sh old open (2nd window via ctrl+alt+n + deep links), snapshot, dev report run + dev real app windows
2027-01-01T20:30:41Z progress:
- 0.9.98.3 data recreated (log-create2), 2nd window via ctrl+alt+n + deep links, ended by SIGTERM with both windows (win-open2); snapshot /work/snap (container)
- dev first real start (win-devfirst): both windows restored, main title shows 7 tabs (old had 4) -> checking; errors.txt only proxy 403
next: dev harness report (running: bash /work/run.sh new report devreport), then dev window persistence test
2027-01-01T20:41:59Z progress:
- wip 1f1e921. clean data (create3 + win-open3: 2nd window via ctrl+alt+n, books via library field link, SIGTERM with both open); snapshot /work/snap
- dev first start: both windows restored with right tabs; errors.txt only proxy 403
- finding: qa491 smart search set (2.0G OXV) not read by dev (engine e34af2750, UnavailableSemanticEngineBackend) -> needsDownload, settings says 'הנתונים עוד לא הורדו'; old set stays on disk
- side: second-instance deep link on 0.9.98.3 Linux keeps a full 2nd process (hive lock) that writes slot 1
next: devreport2 (running), dev window persistence, BODY/VERDICT
2027-01-01T20:53:06Z done: prbody/firstup0101b-fix c2e058e78f2b285d3a016f173e97d9ac864196e9 (wip/fix-firstup0101b fa51998)
