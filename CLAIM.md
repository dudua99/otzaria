claim: 2027-01-01T20:09:02Z worker 00-C
item: winpdfrx0101 check (notes/jan01.md section winpdfrx0101)
instructions: FIX.md + notes/jan01.md winpdfrx0101
2027-01-01T20:10:49Z progress:
- plan: tmp workflow on windows-latest (copied from tmp_win8734.yml pattern), matrix side=dev|pr(8741 merged on dev 0f5df3b1c), harness integration_test/wpdfrx/ : generated 120-page PDF (reportlab, outline), phase A: open, goto page 57, exit; phase B (restart): restored page, library refresh keeps page, mouse drag selection text, PrintingScreen preview sheets, printer 'Microsoft Print to PDF' listed
- wip: wip/fix-winpdfrx0101 (not yet)
next: write harness + workflow, push tmp/winpdfrx0101-run1
2027-01-01T20:18:30Z progress: wip: wip/fix-winpdfrx0101 88c7bc49d (harness integration_test/wpdfrx, tool/wpdfrx, .github/workflows/tmp_winpdfrx0101.yml)
- run1 pushed: tmp/winpdfrx0101-run1 (matrix dev|pr, results to tmp/winpdfrx0101-out-<run>-<side>)
next: read outputs (log.txt RESULT lines, pngs), rerun if harness bug, write prbody/winpdfrx0101-fix; delete tmp/winpdfrx0101-* at the end
heartbeat: 2027-01-01T20:33:45Z (loop, waiting on actions run 53193905097)
2027-01-01T20:36:26Z progress: wip: wip/fix-winpdfrx0101 ec527c5fe
- run1 53193905097 (out: tmp/winpdfrx0101-out-53193905097-dev|pr): both sides same: saved page 57 restored after restart, refresh keeps page+docRef, tab switch keeps page, real mouse drag selects "Page 57 alpha bravo charlie delt"; Ctrl+C did not reach (both); click-clears: dev has=true, pr has=false (one try); print: icon in overflow, harness failed
- run2 53196087975 pushed (print via overflow, context-menu copy, click-clears x3)
next: read run2 outputs, write prbody/winpdfrx0101-fix; delete tmp/winpdfrx0101-* at the end
heartbeat: 2027-01-01T20:48:48Z (loop, waiting on actions run 53193905097)
2027-01-01T20:58:28Z progress: wip/fix-winpdfrx0101 114a29a74; run2 53196087975: same on both sides (click clears 3/3, preview 1 sheet ~4.8 s, context menu 'העתקה'); native dialog not handled -> run3 53198672297
next: read run3 outputs (tmp/winpdfrx0101-out-53198672297-*), write prbody
heartbeat: 2027-01-01T21:03:51Z (loop, waiting on actions run 53193905097)
heartbeat: 2027-01-01T21:18:53Z (loop, waiting on actions run 53193905097)
done: prbody/winpdfrx0101-fix 788421f (2027-01-01T21:21:16Z); tmp/winpdfrx0101-* deleted
note: deleting tmp/winpdfrx0101-* refused (403); prbody head b4a3473 says the coordinator must delete them
