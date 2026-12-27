claim: fix-load-font
started: 2026-12-27T10:54:47Z
worker: 00-W7
what: perf load-font: buildWhen of outer SettingsBloc builder in _buildReader + live read in LoadContent (62b8b87cc) on new dev, measure normal/weak 14 text tabs
instructions: FIX.md + notes/round24.md + notes/load27.md + QUEUE.md line load-font
wip: wip/fix-load-font (to come)
done so far:
- branch perf/reader-font-buildwhen-load-font from upstream/dev e34af2750: lib diff = c73895501..62b8b87cc (applies cleanly); new test file test/text_book/view/text_book_reader_font_build_test.dart (harness of load-hidden test, only the 2 load-hidden2 tests)
- Flutter 3.50.1 in ~/flutter; apt CI deps installing
next: commit test (fail on dev) + fix, push wip; then build profile probe (wip/fix-load-hidden2 hidden_tabs_probe.dart) for dev / dev+font / dev+font+load-hidden, 5 runs each normal + 1 weak
