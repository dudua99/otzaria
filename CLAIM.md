claim qa-4278r by worker 99-U9 at 2026-12-24T20:21:18Z
instructions: QA.md + notes/4278r-qa.md + notes/4278r.md
task: independent QA + 1 required correction of fix/reader-scroll-pixel-snap-4278r
wip: wip/qa-4278r (not yet)

heartbeat 2026-12-24T20:35:13Z
wip: wip/qa-4278r a744835b0
done so far:
- correction 1: wrapper is a repaint boundary; shift applied in a custom OffsetLayer at composite time (no markNeedsPaint per step). probe qa4278rqa/zz_paint_probe_test.dart: outside-viewport paints per sub-px step dev 0 / a48b5790a 48 / new 0.
- check 2: corrections without notify were stale on a48b5790a (10 blurred rows); new layer recomputes at composite -> 0. test/widgets/pixel_snapped_scroll_offset_test.dart (2 tests, both fail on a48b5790a).
- reader list package (positioned_sliver_list 0.2.5 compat) = single CustomScrollView: no two-viewport case.
running: /tmp/w/bg_setup.sh (probe env setup + fetch_real_library v44 + native deps) for the scroll probe dev vs branch.
next: suites test/text_book test/widgets, analyze/format/ui_lint, scroll probe (normal+weak) ברכות + שו"ע או"ח, places (check 3), merge-tree, prbody/4278r-qa.
heartbeat: 2026-12-24T20:54:17Z (loop; probe builds/runs in /tmp/w)
