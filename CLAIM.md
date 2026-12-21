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
