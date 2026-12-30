claim: fix-swap5994
time: 2026-12-30T09:11:37Z
worker: 99-U8
will: swap5994 per notes/pal30.md + FIX.md
instructions: FIX.md + notes/pal30.md section swap5994

heartbeat: 2026-12-30T09:23:42Z
wip: wip/fix-swap5994 369080c32
done so far:
- test/zz_tmp/swap_measure_test.dart (on wip): narrow<->wide switch on dev keeps content (ReadingScreen, reader lines, search list); disposes only chrome: 200-500 states (rail <-> bottom NavigationBar, caption buttons). ~0.1-0.3 s per frame in debug test.
- minimise = 0x0 (runner MoveWindow with empty client rect). 0x0 counts as "short" => side navigation; a NARROW window minimised flips to wide (bottom bar disposed, _SelectableAnimatedBuilderState x14) and back on restore.
- ticker_quad_test: 16,000 AnimatedOpacity unmount = 70 ms: TickerMode listener removal not the 8 s.
- bc12beacf (fixed-shape skeleton, 20.08) is already in tag 0.9.98.3.
next: decide fix (keep last layout decision while size is empty) vs NOT READY; write prbody.

heartbeat: 2026-12-30T09:27:12Z
wip: fix/layout-swap-5994 3f7c6826b (test 5a6bb3598 + fix); measurement tests on wip/fix-swap5994 369080c32
next: related tests branch vs base, analyze/format/ui_lint, merge-tree, prbody

done: prbody/swap5994-fix ec6eb87e5 (branch fix/layout-swap-5994 @ 3f7c6826b) 2026-12-30T09:41:00Z
