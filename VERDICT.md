READY
Branch: perf/context-menu-panel-once-btn-readerA2 @ 17eb8f082 (2 commits on upstream/dev f5804bbf2: fb2d21b3c test, 17eb8f082 fix). Only packages/otzaria_context_menu (lib +52 −43 = net +9; one new test file). No lib/ change, no pubspec change.
PR title: ביצועים: פתיחת תפריט הקשר אינה בונה את כל הפריטים פעמיים
Win type: a proven needless rebuild removed by a very small change (rule of notes/btn-readerA2.md). Time on weak is small (−2.6 ms of 22.8 ms build per open); it is NOT a ≥20 ms win — say so in the PR (BODY does).

What: every context menu of the app (reader right click, library, commentary, PDF, tabs) built its panel twice: hidden to measure, then _repositionContextMenuWithinOverlay did markNeedsBuild on the whole OverlayEntry, whose builder made a new _AppContextMenuPanel -> every item rebuilt (3 times with a deferred entry). Now only Positioned/Visibility listen to a ValueNotifier<int>; the panel is the ValueListenableBuilder child and is kept. _rebuildOpenMenu (theme/presentation change) still rebuilds everything.

Numbers (real app, Linux profile, Xvfb, library v44, probe perf/action-probe-btn >= 68c650bb3, tree = upstream/dev f5804bbf2 + #8205 844c5bac1 merged locally):
| | before | after |
|---|---|---|
| widgets built by a right click (normal, --count-builds) | 2,348 | 1,480 (−37%) |
| 2nd frame build (reposition/show), weak, median of 15 warm opens / 5 launches | 2.77 ms (1.78-3.94) | 0.45 ms (0.26-1.88) |
| sum of frame builds of the action, weak, median | 22.8 ms | 20.2 ms |
| 1st frame build, weak | 18.4 ms | 18.2 ms |
| reaction / content ms, normal, 5 launches | 101 / 173 | 118 / 195 (noise: 65 / 137) |
| reaction ms, weak, 5 launches (no frame log) | 116 | 153 (bimodal after-runs: launch 3 = 110-121, others 140-199; frame-build medians above are the reliable comparison, taken back to back in timing2) |
Raw: wip/fix-btn-readerA2 @ 9c7597590, run-u9/{base1,after1,timing,timing2}; scripts run-u9/a2run.sh, timing.sh, timing2.sh (+ probe-sumbuild.py = local probe log line 'frame builds us', never committed), frames.py, med.py.

Reproduce: tree = upstream/dev + merge of #8205 + `git checkout origin/perf/action-probe-btn -- tool/perf_probe integration_test` + a2_test.dart (this prbody) as integration_test/action_probe/a2_test.dart; python3 probe-sumbuild.py; `run_action_probe.sh --scenario integration_test/action_probe/a2_test.dart --cpu weak --runs 5 --only 'context menu'` before and after applying the 2 commits; `python3 frames.py <grep 'frame builds us' of the app logs>`. Counts: `--cpu normal --runs 1 --count-builds`.

Equality / quality: same widget tree, same order, same position code (fields unchanged); first frame still hidden+measured, second shown at the final place. Package suite 192/192 (position: menu_anchor_direction, touch_open_position, narrow_viewport; keyboard: menu_keyboard; submenus; width). App: the 85 test files that touch context menus / right click: 1,413 pass (the 2 'failures' are helper files without main: test/support/preview_selection_helpers.dart, test/test_helpers/toc_target_menu_harness.dart). flutter analyze of the package clean, dart format clean. Not run: full app suite, ui_lint (no UI change).
Open PRs: no file of perf-avoid-files.md; no open PR touches packages/otzaria_context_menu/lib/src/context_menu_region.dart (per notes/perf-avoid-files.md).

Candidates looked at (ACTIONS.tsv a1-a3):
- a1 right click: FIXED (above).
- a2 commentators submenu: 4,130 widgets = ~50 commentator rows built once each (content) -> fine.
- a3 click on a line (with #8205): 1,570 widgets: Scaffold + toolbar (ResponsiveActionBar: 10 BarButton, 11 IconButton, 15 Tooltip) + list item wrappers, because text_book_screen.dart:990 buildWhen shouldRebuildReader is true for a selection change. NEXT, after #8120(ours) #7528 #6220 (they hold text_book_screen.dart); not measured in ms.
- next/previous section and chapter: left to btn-nav4 (claimed).
Ledgers: FILES.tsv 14 yes / 3 partial / 34 no + 5 new rows (menu package, app_context_menu, reader_context_menu) -> PARTIAL coverage of the area: continue from lib/book_common/selection/commentary_copy_guard.dart (first "no" row). ACTIONS.tsv: readerA rows + a1-a3; h1-h12 (range editor) = local setState only.
Not done: copy / highlight / note / dictionary / page up-down actions not probed (scenario has right click, submenu, click line only).
