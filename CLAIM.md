claim fix-btn-click300b 2026-12-24T12:47:17Z worker 99-U9
instructions: FIX.md + notes/round24.md + notes/btn.md + note for btn-click300b
wip: wip/fix-btn-click300b (not yet)
next: read notes, setup flutter
2026-12-24T12:51:02Z progress:
base: perf/first-click-now-btn-click300 @ 81ea22d74 (its QA head so far), own branch perf/first-click-now-search-btn-click300b
done so far: read code. Plan: tantivy main card + sibling rows and semantic card -> FirstTapNow with waitIf (pane closed / same result shown / modifier) ;
 double tap bumps _previewRequestId (drops in-flight preview + late focus); semantic: preview feedback event delayed until the double-tap window closes, cancelled on double.
 external list: NOT safe (toggle sets _openingId so _openResult during it returns early; non-downloaded books open directly on first click → second click lands on reader) → stays waiting.
next: tests in test/search/search_result_preview_toggle_test.dart + semantic test, then code
2026-12-24T13:11:10Z heartbeat: wip/fix-btn-click300b = tree of local a6c3940c6 (tests 8bf88dff8 + fix). tantivy main+siblings + semantic done; external stays waiting (reason above).
 running related suites (85 files list = grep importers of touched files) branch vs base worktree @81ea22d74; logs local only. re-run: flutter test -j 1 <files>
next: suite counts, ui_lint, merge-tree vs #8046 etc, probe numbers (needs real library+index: maybe skip → widget timing only), BODY/VERDICT
2026-12-24T13:16:25Z heartbeat: semantic card wrapped in the screen (no conflict with #8046 now: merge-tree clean). Local HEAD a6c3940c6-amended; will push wip after suites.
 running: action probe before (/home/user/mbefore = 81ea22d74 + probe files of perf/action-probe-btn 68c650bb3 + scenario search_click_test.dart = btn-search's search_test.dart head + 3 actions: search switch preview / search first preview / search double click opens), normal, 5 runs; then after.
heartbeat: 2026-12-24T13:31:28Z (loop)
2026-12-24T13:43:24Z before probe done (normal, 5 runs): switch preview content warm 591 ms med / cold 602; after build running (/tmp/w/probe-run.sh /home/user/mafter after)
heartbeat: 2026-12-24T13:46:29Z (loop)
heartbeat: 2026-12-24T14:01:31Z (loop)
2026-12-24T14:06:35Z after normal done: switch preview 591->160 warm, 602->170 cold; double click opens content 417->514 (noise 343, control row +78 drift), syscr +13.6k (preview of the first click loads). running weak 3 runs before/after (/tmp/w/probe-weak.sh)
heartbeat: 2026-12-24T14:16:33Z (loop)
done: prbody/btn-click300b-fix 031ba10c4 (NOT READY / OWNER DECISION: trade-off), branch perf/first-click-now-search-btn-click300b @ 7ee4e877e 2026-12-24T14:25:14Z
