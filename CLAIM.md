claim: 2027-01-01T04:27:12Z worker 00-C
what: speed56 perf (PDF opening, scrolling, thumbnails, zoom), per notes/jan01.md speed43-45 rules + round29 perf rules
instructions: WORKER.md + FIX.md + notes/jan01.md (speed55/56/57, speed43) + notes/round29.md
wip: wip/fix-speed56 (not yet)
next: read older TABLE.tsv for PDF, set up flutter, counting test
heartbeat: 2027-01-01T04:29:16Z
done so far:
- read older TABLE.tsv: speed32a (open/scroll/zoom/thumbnails real app: no app waste), speed37 + speed46 (in perf/round-0101, PR 8678: left-pane tab rebuild, commentary panel 3x, library filter) -> do not redo
- code read: controller listener per frame (_onPdfViewerControllerUpdate), zoom bar buildWhen, state equality _ContentKey, thumbnails/outline/page number listeners: all already guarded
next: rebuild-count probe widget test (real pdfium, like test/pdf_book/pdf_hidden_thumbnails_page_turn_test.dart) for wheel scroll, ctrl+wheel zoom, thumbnails tab; worktree /home/user/w56 branch perf/pdf-0101 on upstream/dev 1c6c0fe91
heartbeat: 2027-01-01T04:41:10Z
wip: wip/fix-speed56 cc8993cab (test 4433c3ad6 + fix cc8993cab: zoom bar rebuilt whole per zoom frame; counts zoomIn3 1164->359, ctrl+wheel10 3014->1024)
probe (not committed): per-root rebuild attribution via debugOnRebuildDirtyWidget; scroll: only scrollbars + pdfrx StreamBuilder + book-view turn-button ListenableBuilder (3 el/frame in continuous mode)
next: second candidate (horizontal scrollbar/turn buttons rebuild per vertical scroll frame, small), then related tests branch vs dev, ui_lint, merge-tree vs open PRs, prbody/speed56-fix with TABLE.tsv
running: flutter test -j 2 test/pdf_book test/tabs in /home/user/w56 (branch) and /home/user/base56 (dev), logs /tmp/t56-*.log 2027-01-01T04:42:40Z
done: prbody/speed56-fix 05da85e (perf/pdf-0101 @ eec1b0d99)
