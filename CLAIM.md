claim: re8320 fix
time: 2026-12-27T09:56:00Z
worker: 00-W4
plan: fix CI red tests of PR #8320 (focus on show after hidden tab), per FIX.md + queue row
wip: (none yet; branch perf/reader-loads-load-reader @ 84217ca52 on origin)
instructions: FIX.md + queue row re8320
done so far:
- reproduced: 5 failures in test/tabs/reading_screen_text_input_focus_test.dart on branch (Linux, flutter 3.50.1)
- env: needs apt libgtk-3-dev for super_native_extensions
next: find why focus on show depends on content reload
heartbeat: 2026-12-27T10:09:29Z
findings:
- #7323 (2 tests): TextBookScreen requests content focus only in a post-frame callback of the BlocBuilder build; on dev the show-reload emitted a state -> build -> focus. Real regression (Ctrl+Tab from plugin tab on Windows): fix = run the same focus request when TickerMode turns enabled.
- #6160 (3 page-shape tests): fixture artifact. Test emits full content into the bloc bypassing flag tracking, then ApplyBookContentRanges(1500) -> loadedLineFlags all false except 1500; page shape draws unloaded lines empty. dev's show reload re-marked 0-260. Real app paths always set flags. Fix fixture: apply full content range via bloc.
next: implement in lib/text_book/view/text_book_screen.dart + fixture, run test/tabs + test/text_book branch vs base
heartbeat: 2026-12-27T10:13:36Z
wip: wip/fix-re8320 ff9266f1f
done so far:
- fix + fixture committed (ff9266f1f), focus test file 22/22 pass; 7323 fails without lib fix
running: flutter test -j 1 test/tabs test/text_book on branch (/home/user/otzaria) and dev (/home/user/base), logs /tmp/suite-*.log
next: compare counts, merge-tree vs dev e34af2750 and open PRs, push branch, write prbody
heartbeat: 2026-12-27T10:28:38Z (loop)
heartbeat: 2026-12-27T10:43:40Z (loop)
done: prbody/re8320-fix 16ad1f4 (branch perf/reader-loads-load-reader @ f79101fab) 2026-12-27T10:49:26Z
