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
heartbeat: 2026-12-30T23:29:27Z
done so far:
- test commit + fix commit on local branch perf/dialog-8480b (in wip/fix-dialog8480b merge commits): RouteStatusScope leaf in content_covered.dart; dialog cycle with 12 tabs: rebuilds 1192 -> 520, first frame (debug test) 16.6 -> 12.9 ms median.
next: running related suites branch vs base (test/tabs navigation text_book pdf_book widgets shortcuts tzurat_hadaf search), then analyze/ui_lint/merge-tree, prbody.
heartbeat: 2026-12-30T23:41:12Z suites running (flutter test -j 2 test/tabs navigation text_book pdf_book widgets shortcuts tzurat_hadaf search, branch + ../base)
heartbeat: 2026-12-31T00:05:21Z suites still running
heartbeat: 2026-12-31T00:19:57Z first suite run: branch +12868 ~14 -3, base +12891 ~14 -4 (base had the measure file, +9); same 3 failures + new test fails on base. Re-running with -r json to compare per-file counts
heartbeat: 2026-12-31T00:30:02Z json suites running; branch pushed perf/dialog-8480b @ 17db455d9

takeover: 2026-12-31T07:47:01Z from 06b8f8d14 (worker 00-A)
next: per-file suite comparison branch vs dev, analyze/format/ui_lint/merge-tree, BODY, prbody/dialog8480b-fix
running: related suites (-j 2 -r json) branch rebased on dev aa70ad07f (/tmp/wd, local 43e9bbe3d) and dev (+ new test file): script /tmp/aud/run.sh; files: test/navigation/tab_search_menu_test.dart test/navigation/main_window_library_load_failure_test.dart test/text_book/view/text_book_font_size_settings_sync_test.dart test/tabs test/pdf_book/pdf_trackpad_tab_swipe_test.dart test/navigation/side_panels
heartbeat: 2026-12-31T07:47:42Z
done: prbody/dialog8480b-fix ba9d194 (2026-12-31T08:03:39Z)
