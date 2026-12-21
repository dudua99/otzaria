claimed: 2026-12-21T21:01:28Z worker U10
item: 7385t research — trackpad tab swipe fails in page_shape
instructions: FIX.md + notes/7385t.md
wip: wip/fix-fix-7385t (none yet)
next: read notes, reproduce on dev
heartbeat: 2026-12-21T21:03:24Z
wip: wip/fix-7385t 648555ea0 (on upstream/dev a1ec75174; test added at end of test/tabs/tab_swipe_detector_test.dart, group '#7385')
done so far (step 1 of notes/7385t.md, PLAIN child, not page_shape):
- real TabSwipeDetector + PageView, RTL, surface 1280x800, 2 tabs, trackpad pan stream 25 updates to (723,39) every 15ms, panZoomEnd at +0 and at +70ms: BOTH switch to tab 1; log velocity 1928, page 0.56 (= 723/1280). So (a) a 70ms gap before PointerPanZoomEnd does NOT zero the velocity in Flutter 3.50.1 test (VelocityTracker looks at gaps BETWEEN samples, not sample->end), and (b) with a plain child the page follows the fingers 1:1.
- => the report (velocity 0 in all 5, page 0.28-0.36 for dx 723-1044) points at something specific to pageShape: either the samples reaching the recognizer are sparse/irregular (>40ms between samples = busy frames while page_shape rebuilds during the swipe) or something moves the PageView position back during the drag. page_shape has no PointerPanZoom/InteractiveViewer/horizontal recognizers (grep lib/text_book/view/page_shape: only _HorizontalDragHandle at page_shape_screen.dart:1790/3449 — check if it sits in the hit path and joins the arena).
interrupted: 2026-12-21T21:03:24Z worker U10 stopped (run time budget)
next: same test with the real PageShapeScreen as tab content (harness: test/text_book/view/page_shape/*), compare page progress/velocity; check _HorizontalDragHandle arena participation; if no proof -> add diagnostics commit (update count, max page, last-update->end gap, frame times) per notes step 3. Also the read-only check of rtl_selection_shortcuts.dart:432 null-check on dev (notes/in/7385-report.md).
takeover: 2026-12-21T22:38:00Z from 0cb47d70808d42ee10daa7164ae4bccacbc668df by worker 99-U8
next: continue from U10's next: (PageShapeScreen tab content swipe test)
heartbeat: 2026-12-21T22:39:51Z 99-U8 — real-app (Linux, v44) swipe test running: integration_test/swipe_7385_test.dart (2 tabs, שו"ע או"ח in regular vs pageShape, synthetic trackpad panZoom streams 25x15ms / 60x8ms / gap70, log TabSwipeLog + page progress). Analysis: velocity 0 = normal non-fling DragEndDetails (isFlingGesture false), so the defect is page < finger travel.
heartbeat: 2026-12-21T22:47:02Z 99-U8 — run s2 REPRODUCED the report pattern once in the REAL app (regular view, 25 updates + 70ms pause): page stalled at events 4-9 (+0.010,+0.001 instead of +0.072 each), 0.467 at last update, 0.25 at settle, velocity 0 → back to tab 0. pageShape runs OK in s2. Running s3 with per-event page + ScrollActivity + TabsBloc emissions, 3 repeats each.
heartbeat: 2026-12-21T22:57:08Z 99-U8 — ROOT CAUSE: ScrollPositionWithSingleContext.jumpTo ends with goBallistic(0) → PageScrollPhysics spring to nearest page after EVERY swipe update; frames between samples pull the page back. Test (fails on base: page 0.43 vs 0.565) 3334be57d + fix (position.drag/DragScrollActivity) pushed to wip/fix-7385t. next: real-app before/after run, full tabs suite, result.
done: prbody/7385t-fix eae41b3da (READY, branch fix/trackpad-tab-swipe-spring-7385 @ 616d37b5b) 2026-12-21T23:22:55Z 99-U8
