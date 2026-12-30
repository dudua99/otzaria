claim: dialog8480b perf
time: 2026-12-30T23:11:44Z
worker: 99-U10
instructions: FIX.md + notes/round29.md perf29 + QUEUE dialog8480b line
next: count rebuilds on dev for dialog/menu/tooltip/snack over text book, PDF, page shape
heartbeat: 2026-12-30T23:22:00Z
wip: wip/fix-dialog8480b fc98739b6 (test/tabs/zz_measure_test.dart = measurement only, not for PR)
done so far:
- measured on dev 87075345d (widget harness of reading_screen_background_resize_test, 4/12 tabs): dialog open+close rebuilds in ReadingScreen chrome (outside books) 332 (4 tabs) / 748 (12 tabs) elements: ReadingScreen.didChangeDependencies depends on ModalRoute.isCurrentOf -> whole build (per-tab wrappers) rebuilt. Books: fg 193 (focus moves, legit), bg 18-66 TapRegion (Flutter, known). snack: 85 fg + 82 rs; tooltip: only hover, fg 157.
next: move route dependency to a leaf widget above the reading body (RouteStatusAnchor with leaf context), counting test first
