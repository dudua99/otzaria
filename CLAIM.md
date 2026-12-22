claim: qa-7949
time: 2026-12-22T09:49:12Z
worker: 99-U9
what: QA.md for fix/tap-outside-hit-test-7949 @ 79a2014e39 (coordinator's fix; MiddleClickAutoScroll MouseRegion opaque:false)
instructions: QA.md + notes/7949q.md + notes/linuxshots/SHOTS.md
wip: -
done so far: -
next: read diff, fail-on-base, items 1-5 by reading, suites, then real-app shots
heartbeat: 2026-12-22T09:51:58Z
done so far: read diff + app.dart wrappers (item 1 OK: VirtualWindowFrame/DragToResizeArea, AppVirtualWindowFrame, FrameStatsOverlay put child first, overlays above; nothing behind wrapper). opaque:false from 25babc85c (6.12 palmoni5). item 4: other opaque:false (pane_drag_handle, talmud_daf_view, pdf_book_screen x2) are local under Material -> no outside-tap loss; adaptive_side_pane documents the trap (01bd8cd5c). item 5: only 7949/7265 in notes/in.
running: suites branch (/tmp/qa7949_branch.log) + dev worktree /root/base7949 (/tmp/qa7949_base.log), flutter test -j 2 test/{widgets,search,navigation,shortcuts,text_book,pdf_book}
next: fail-on-base for the 3 new tests, then real-app shots per SHOTS.md
heartbeat: 2026-12-22T09:59:54Z
done so far: fail-on-base: 2 of 3 new tests fail on dev (Expected <1> Actual <0>; MenuAnchor item still found). Probe wip/qa-7949 @ 0fa35a97e (SearchDialog under MiddleClickAutoScroll, mouse, windows): dev -> scope menu stays OPEN on empty dialog area + search field; fix -> CLOSED, dialog stays.
running: suites (see previous heartbeat)
next: wait suites; analyze/format/ui_lint; merge-tree vs open PRs; write prbody/7949-qa (REAL SHOTS NEEDED)
heartbeat: 2026-12-22T10:20:41Z (suites still running)
heartbeat: 2026-12-22T10:30:36Z (suites ~7.7k tests, still running)
done: prbody/7949-qa 55b89b35f82f36e062c2db9a63308166b6831660 (READY, REAL SHOTS NEEDED)
time: 2026-12-22T10:56:09Z
