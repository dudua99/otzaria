claim fix-8401b at 2026-12-29T05:40:02Z by worker 00-B
instructions: FIX.md + notes/new29b.md section 8401b (+ prbody/8401-fix, wip/fix-8401 @ 1d65c0769)
wip: wip/fix-8401b (not yet)
next: read prbody/8401-fix, wip/fix-8401, port the two paths to failing tests
heartbeat: 2026-12-29T05:43:06Z
wip: wip/fix-8401b e1cc268d7 (test only)
done so far: test/text_book/view/combined_view/arrow_hold_lost_key_up_test.dart - both paths fail on dev through the real CombinedView (A: stale opposite arrow, B: mouse click on the inline commentary card mid-hold)
next: fix in lib/widgets/misc/progressive_scrolling.dart: (a) reverse only to an arrow this widget got KeyDown/Repeat for; (b) tick stops when HardwareKeyboard says the held arrow is released (same as pdf_book_screen _startContinuousScroll)
