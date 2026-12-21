claim fix-7261r
worker: 99-U10
started: 2026-12-21T07:59:03Z
instructions: FIX.md + notes/7261r.md + notes/in/7261.md
plan: real Linux app probe of Alt+Down/Up in side/below commentary views
next: setup
progress 2026-12-21T08:03:13Z: env ready (Flutter 3.50.1, WPE+lunar+libjpeg62, v41 DB sha OK); probe test written (local /tmp/w/probe/probe_7261_test.dart, real Alt+arrow key events, BlocObserver stack at UpdateSelectedIndex)
next: build linux debug + run probe on upstream/dev a1ec75174
progress 2026-12-21T08:19:30Z: probe on dev a1ec75174 runs A-J (side/below/plain/pageShape, Alt+Down/Up slow+fast, real tap + sendKeyDown/Up altLeft+arrow, linux AND windows key data): selection KEPT in all, bar painted at the landed segment. Running edge scenarios K-Q (cross chapter heading, held key repeat, continuous mode, long paragraphs)
next: if still kept -> NOT-REPRODUCED prbody + REPLY.md
heartbeat: 2026-12-21T08:20:10Z (loop)

takeover: 2026-12-21T16:13:51Z from 7144ddd19 by 99-U9 (no wip, probe file was local only — redo probe on current dev; K-Q edge scenarios pending)
next: setup per SHOTS.md, rewrite probe
heartbeat: 2026-12-21T16:18:57Z env: apt+WPE 2.48.7+lunar libs+libjpeg62 done, v41 DB at ~/.local/share/otzaria/books; widget-level check: long segment (>viewport) Alt+Down keeps selection (position isTarget covers it)
next: build linux debug + write integration probe (side/below, Alt+Down/Up, quick double, long paragraphs, chapter heading, key repeat, continuous mode)
progress 2026-12-21T16:32:27Z: run2 on dev a1ec75174 (real Linux app, v41, real Alt+arrow key events linux+windows keydata): selection KEPT in all A-J + K-Q (side/below/plain/pageShape; slow, fast double, held repeat, cross chapter heading, continuous mode, long paragraphs in מיקרופדיה תלמודית + רמב"ם שבת). Run3 checks SelectionGutterPainter bar painted.
next: if bar painted -> NOT-REPRODUCED prbody + REPLY.md
heartbeat: 2026-12-21T16:36:26Z (loop, probe build/run)
heartbeat: 2026-12-21T16:51:29Z (loop, probe build/run)
progress 2026-12-21T16:53:52Z: REPRODUCED a real defect in the real app (below view): after Alt+Down the landed short line is dropped from visibleLines on the next re-measure (commentary expands under it) -> next Alt+Down skips a segment / Alt+Up stuck; same path clears selection in side view on any re-measure. Root: landed correction in LineScrollController._measure only at landing (3ca4b15f97) + measured-line remnant filter (8a314373f3). wip/fix-7261r: test 1de4c240b7 (fails on dev: visibleLines [33..42]) + fix (sticky _landed).
next: related suites branch vs base, analyze/ui_lint, real-app probe AFTER, merge-tree, prbody
heartbeat: 2026-12-21T17:06:33Z (loop, probe build/run)
progress 2026-12-21T17:13:15Z: real-app AFTER probe on 1aa33d0208: below view no skip (10->11->12->11, top==sel). merge-tree clean vs dev + 42 open PRs; ui_lint no new. Related suites (464 files, -j1) running: /tmp/cl/rb.log (branch) /tmp/cl/rbase.log (base a1ec75174); rerun: flutter test -j 1 $(cat related list: test/text_book/** + tests importing line_scroll_controller|reading_position|text_tab|combined_book_screen|text_book_screen)
next: suite counts, prbody/7261r-fix READY (Refs #7261) + REPLY.md
heartbeat: 2026-12-21T17:21:36Z (loop, probe build/run)
heartbeat: 2026-12-21T17:36:40Z (loop, probe build/run)
done: prbody/7261r-fix ea8bfcbd33c7536514d7d9b965e5b7fe5f46a26b (READY, branch fix/alt-arrow-landed-segment-7261 @ 29622028f9)
