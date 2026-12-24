PARTIAL
Branch: perf/page-shape-double-load-btn-comm2 @ e2f19b695 (3 commits on upstream/dev cd5783445: test 59f5d7b6b, change 1cbb9573f, guard e2f19b695; lib +12 lines). NOT proposed as a win: see E1. WIP + all raw data: wip/fix-btn-comm2 (folder btn-comm2/). (wip/fix-btn-comm2-code is a stray copy of the code branch; deleting it was refused by the proxy.)
PR title if the coordinator still wants it: צורת הדף: שינוי טור אינו טוען שוב את ההגדרה ואת הקישורים
Base: upstream/dev cd5783445. Library v44-20261218123905 (seforim.db opened read-only; link indexes checked = the 6 of the release). Action probe perf/action-probe-btn 68c650bb3 (weak numbers are from >= 68c650bb3).

Summary: none of E (page shape) clears the btn rule (>= 20% AND >= 20 ms of a user action on weak). E1 (the double load) is real and is removed by the branch (count 2 -> 1 link refresh per column change, same screen), but the real action does not get faster: the second refresh is cheap (the bloc queues it behind the first, the links are equal, and the UI did not rebuild more for it). E2/E3 are under 20 ms of background work. D was answered (all built lines are on screen; the excess is rebuild passes, ~7 builds per visible line). F, C and G were NOT measured: continue from F (see "next").

## Measured: page shape, switch the commentator of a column (right click > החלף מפרש > a commentator)
Scenario integration_test/action_probe/page_shape_test.dart (in wip, btn-comm2/). בראשית, columns view; the reps alternate רש"י/רמב"ן -> אבן עזרא (slow content, ~1 s, the text of אבן עזרא) and -> רמב"ן (fast). 5 launches x (1 cold + 3 warm) per side; medians of 20 samples.
| cpu | build | reaction | content | ui_block | cpu_ms (15 s) | ui_cpu_ms | max_build_ms | lag_run_ms | lag_wait_ms | frames |
|---|---|---|---|---|---|---|---|---|---|---|
| normal | dev | 144 | 628 | 92 | 6335 | 1658 | 42 | 33 | 26 | 10 |
| normal | branch | 156 | 642 | 114 | 6990 | 1769 | 47 | 40 | 34 | 11 |
| weak | dev | 169 | 1492 | 341 | 9260 | 1454 | 105 | 41 | 255 | 21 |
| weak | branch | 188 | 1571 | 329 | 10005 | 1480 | 110 | 43 | 270 | 22 |
Rebuilt widgets (builds sample, one per launch): dev 9480 9450 9438 9438 9450; branch 10195 10180 9438 9438 9429; second pair of launches with the equality dump: dev 9424 9424, branch 9436. => no difference beyond noise (the two 10,19x samples are +18 ReaderLineBlock of the new column; not repeated).
Equality: after each switch and after opening the columns view, every column (book, highlighted lines, lines on screen and their y offset) was dumped once the screen was quiet: the set of dumps is identical on dev and on the branch (md5 3f0204f3a279e2e4b2e22796875b896a both; btn-comm2/eq/).

## Candidates
| # | candidate | file:line (dev cd5783445) | numbers | verdict |
|---|---|---|---|---|
| E1 | a column change (switch commentator, hide column, show hidden) refreshes the links, saves, and the save comes back through PageShapeSettingsManager.configurationChanges -> _loadConfiguration(onlyIfChanged) compares with _lastConfiguration of the FIRST load -> full reload: setState, a second RefreshLinksForCurrentWindow, super-commentator discovery again | page_shape_screen.dart:407, 429-437, 473-491, 1046, 1070, 1097 | count: one switch = 2 RefreshLinksForCurrentWindow on dev, 1 on the branch (test page_shape_column_change_single_refresh_test.dart, red on dev: "Expected 2, Actual 3"); hide column the same. Real action: table above, no gain | rejected as a win (no measurable gain); the branch is a correct cleanup (same screen, proven) if the coordinator wants it |
| E2 | getBookLinkTargetsSummary twice per new column commentator: screen discovery (L646, cached per screen) + every pane load (_initCommentaryAnchors L2673) | page_shape_screen.dart:646, 2673 | harness on v44 (warm median of 5 / cold): רש"י על בראשית 46/220 ms, רמב"ן על בראשית 27/56, אבן עזרא 33/48, אור החיים 21/35, רש"י על ברכות 27/107, תוספות על ברכות 26/64, משנה ברורה 61/92, ביאור הלכה 23/31, מגן אברהם 61/103. Runs in Isolate.run (UI thread free) | rejected: < 20% of the action (the action's ui_cpu alone is 1.4-1.8 s); sharing it needs a per-screen cache that can go stale after a library update |
| E3 | getBookToc per pane only for the scroll-bar hover label | page_shape_screen.dart:2944 (_loadCommentaryToc) | same harness: 4-15 ms warm, 9-105 ms cold per pane | rejected: < 20 ms; loading it on the first hover would show the label late (quality) |
| D | columns view opening: 11,800 / 13,736 widgets built, 168 ReaderLineBlock and 170 SmartTextWidget builds, SimpleTextViewer built 15 times | page_shape_screen.dart / simple_text_viewer.dart | on screen after opening: MAIN 8 lines, רש"י 5, רמב"ן 4, אונקלוס 7 = 24 lines; built == shown in every viewer (no off-screen lines). So ~7 builds per visible line: rebuild PASSES after the first frame, not extra lines | next: the same question as btn-reader2/btn-reader3 (passes after the first frame); owner of each pass not found yet |
| F | commentators tab: every selectedIndex change -> _onChapterSelected -> LoadAllLinksForIndices for the whole chapter (<= 3000 lines) -> bloc _loadLinksInBackground(force: true, forceLoadAll: true), which skips _isLinksWindowSufficient | commentators_tab_screen.dart:762-773 (listener), 651-666; text_book_bloc.dart:3989 | NOT measured: scenario comm_tab_test.dart: 'line click' alone 3,250 widgets, ui_cpu ~1.5 s; 'line click, commentators tab open' setup failed in 2 of 4 reps ("Bad state: No element"), the other 2 equal to 'line click' (3,250) -> the hidden tab probably does not listen; the reload then only happens when both are shown together (combined tab / split) | next: fix the scenario (open the commentators tab as a pane of a combined tab), then count LoadAllLinksForIndices + DB reads. Lines 630-680 and 760-775 are outside the hunks of #8144 (1225-1290), #8046 (1339), #7528 (484, 1059, 1078, 1269). A skip for the same chapter must not use _isLinksWindowSufficient (its threshold accepts a window that does not fully cover the chapter) |
| C | one commentator on/off rebuilds the reader | combined_book_screen.dart | not measured on perf/reader-late-passes-btn-reader2 (time) | next |
| G | tzurat hadaf | lib/tzurat_hadaf/view/daf_highlights.dart:1089 (bloc.stream.listen -> _refresh on EVERY bloc emission), :1200 (_refresh rebuilds the highlight spec); daf_selection_actions.dart:641-661 (Ctrl+C re-checks the covered text); talmud_daf_strategy.dart:542 (_refreshPagesProtection per page turn) | not measurable here (no daf data in the v44 download) | coordinator, locally: per daf turn count (1) _refresh calls and controller.spec assignments, (2) _refreshPagesProtection DB statements and ms, (3) Ctrl+C: ms of the covered-text check |

## Open PRs
page_shape_screen.dart: #6319 and #3036 (both "hold nothing", notes/btn.md section 9). git merge-tree of the branch with each: the same conflicts as dev alone (no new conflict).

## Tests
- test/text_book/view/page_shape/page_shape_column_change_single_refresh_test.dart: 2 tests. Test 1 red on dev (3 refreshes instead of 2), green on 1cbb9573f. Test 2 (an outside save while the first load still waits for the defaults) red without the guard of e2f19b695 (the screen stayed in loading), green with it.
- flutter test test/text_book/view/page_shape test/text_book/bloc/page_shape_tab_layout_links_test.dart test/text_book/bloc/links_load_coalescing_test.dart -j 2: 406 passed, 0 failed (on e2f19b695).
- dart format: clean. flutter analyze / ui_lint: not run.

## Reproduce
tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/page_shape_test.dart --cpu normal --data real --runs 5 --warm 3 --count-builds --out before-normal.tsv   (lib at cd5783445)
tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/page_shape_test.dart --cpu weak --data real --runs 5 --warm 3 --no-build --out before-weak.tsv
(the same two on e2f19b695 -> after-*.tsv)
python3 btn-comm2/med.py before-normal.tsv after-normal.tsv before-weak.tsv after-weak.tsv
E2/E3: OTZARIA_BENCH_DB=<v44>/books/seforim.db flutter test test/zz_local/btn_comm2_bench_test.dart (file in wip btn-comm2/; never commit it).
Note: the first page_shape_test.dart in the before/after runs had no dump; the dump version (with 'columns view open') was used only for equality/D (dump-dev / dump-fix).
