claim: topbar30 (perf) started 04:56Z
instructions: FIX.md + notes/round29.md perf29 rules + notes/new29d.md section topbar30
wip: wip/fix-topbar30 (not yet)
done so far:
- hypothesis: scroll -> UpdateVisibleIndecies -> TextBookLoaded rebuild -> LayoutBuilder in ReaderNavCenter (lib/widgets/navigation/reader_nav_center.dart:116) and ReaderBookTitle (lib/book_common/view/reader_book_title.dart:36) markNeedsLayout on every widget update -> propagates to _RenderAdaptiveTopBar (loose constraints)
next: count test in test/text_book/view/text_book_toolbar_overflow_test.dart harness (debugPrintMarkNeedsLayoutStacks)
heartbeat: 2026-12-30T04:59:24Z

done: prbody/topbar30-fix 5d08dbea0 (NOT READY, report only; wip/fix-topbar30 @ 65034ba05) 2026-12-30T05:10:22Z
