claim: fix-7846
worker: 99-U1
time: 2026-12-21T08:08:55Z
what: fix #7846 Tur commentaries stop following anchor markers when a line is selected
instructions: FIX.md + notes/7846.md + notes/in/7846.md
wip: wip/fix-7846 (not yet)
next: read notes, reproduce on upstream/dev a1ec75174
heartbeat 0.000000Theartbeat 2026-12-21T08:19:43Z
branch: fix/tur-markers-follow-selected-7846 (local, from upstream/dev a1ec75174)
done so far: tests added in test/text_book/view/page_shape/page_shape_columns_follow_inline_markers_test.dart
next: confirm fail on dev, fix _markerOffset/_onMainPositionsChanged in page_shape_screen.dart
takeover: 2026-12-21T16:04:58Z from f12a9f462 by worker 99-U8
instructions: FIX.md + notes/7846.md + notes/in/7846.md
next: no wip pushed by previous owner -> start from scratch on upstream/dev
heartbeat: 2026-12-21T16:21:06Z
branch: fix/tur-markers-follow-selected-7846 (local, from upstream/dev a1ec75174)
done so far:
- failing test added to test/text_book/view/page_shape/page_shape_columns_follow_inline_markers_test.dart ('issue #7846': select line 18, drag inside it, commentary must follow markers; line 30 without markers still pins)
- env: flutter 3.50.1 in /opt/flutter, apt libgtk-3-dev needed for super_native_extensions rust build (first build slow)
next: confirm fail on dev; fix: _markerOffset drop selectedIndex guard, _onMainPositionsChanged follow when selected line has markers; glide (not animate) when selection unchanged
heartbeat: 2026-12-21T16:36:03Z
done so far:
- branch fix/tur-markers-follow-selected-7846 pushed: ef2070213 test (fails on dev: commentary stays at 300) + ca2b8be5c fix (page_shape_screen.dart: _markerOffset no selectedIndex guard; _onMainPositionsChanged syncs when the selected line has markers; animate only when selection changes)
- test harness moved to page_shape_inline_markers_harness.dart (2nd test in same file hangs in load)
next: related suites test/text_book/view/page_shape + test/text_book -j 1 branch vs base (/tmp/cl/base), analyze, ui_lint, merge-tree, prbody
heartbeat: 2026-12-21T16:41:38Z branch suite +559 0 fail (page_shape dir + 7 related); base suite running (/tmp/cl/suite_base.log); prbody draft ready
done: prbody/7846-fix 686701dfd (branch fix/tur-markers-follow-selected-7846 @ ca2b8be5c) 2026-12-21T16:47:41Z
