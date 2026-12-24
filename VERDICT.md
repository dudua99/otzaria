READY
Coverage PARTIAL: 9 of 50 files of the unit read in full, 6 in part (FILES.tsv); 10 actions measured in the real app (ACTIONS.tsv), the other ~318 handler lines of the unit not measured. Continue from lib/settings/panels (not read) and the switches of each tab.

Branch: perf/settings-btn-settings1 @ 856768b0e (2 commits on upstream/dev 6bd20bed1)
  3063a8a41 בדיקת אימות: הנתונים שנטענים אחרי פתיחת לשונית מערכת בונים מחדש את כל הלשונית (Refs #1692)
  856768b0e ביצועים: נתונים שנטענים אחרי פתיחת לשונית מערכת בונים מחדש רק את הכרטיס שמציג אותם
PR title: ביצועים: פתיחת לשונית "מערכת" בהגדרות אינה בונה מחדש את כל הלשונית ארבע פעמים
Files: lib/settings/tabs/system_settings_tab.dart (+27 -10, net +17), test/settings/tabs/system_settings_tab_late_rebuild_test.dart (new).
Open PRs: merge-tree clean against #3036 and #8046 (the PRs that touch the settings files); #6283 conflicts with dev already, not with our lines.

The win is modest, judge it: the action is "open the System tab" (the slowest tab: weak reaction ~220 ms, longest own UI run ~60 ms vs ~5 ms in other tabs).
After the first frame the tab got 5 setState calls from data loaded late (versions + book counts, backup status, backup overview, 2 backup paths): the whole tab
(~1,900 widgets each time) was rebuilt 4 times. Now each loader bumps a ValueNotifier of the one card that shows its data (version card / advanced card), wrapped in
ListenableBuilder; nothing else changes (same fields, same widgets, same text).

| measure (5 launches per side, 4 samples each, median) | before (dev) | after | change |
|---|---|---|---|
| widget test: widgets rebuilt after the first frame | 4,013 (tab rebuilt 4 times) | 1,170 (tab 0 times) | -71% |
| real app, widgets built in the action (normal, --count-builds) | 5,804 / 7,083 | 4,564 / 4,997 | -21% .. -36% |
| weak: reaction ms (click → tab shown) | 233 | 205 | -12% |
| weak: UI-thread CPU ms in the action window | 213 | 185 | -13% (-28 ms) |
| weak: longest UI block ms | 202 | 186 | -8% |
| normal: reaction ms (recheck C, 5+5 launches) | 166 | 165 | = (raster-bound without GPU) |
| normal: UI-thread CPU ms (recheck C) | 217 | 226 | = noise (the first B run gave 483: single samples 171..1,108 from background work in the 15 s window; C repeated both sides) |
| normal: widgets built (recheck C) | 5,804 / 7,077 / 7,083 | 4,564 / 4,997 | -14% .. -36% |
| RSS MB | 888-892 | 892-893 | = |
Weak numbers come from perf/action-probe-btn f1509e686 (≥ 68c650bb3). The time numbers are near the noise; the rebuild counts are not.

Candidates looked at (accepted and rejected):
| # | action | finding | numbers | verdict |
|---|---|---|---|---|
| 1 | open System tab | 4 late full rebuilds of the tab | above | FIXED |
| 2 | any switch in any tab (measured: "שמירת התאמות לכל ספר בנפרד") | 8,225 widgets rebuilt, most of them BEHIND the settings window: reader lines (ReaderLineBlock, SmartTextWidget), library grid (CategoryGridItem, NavTreeTile), title bar, tools launcher. 58 BlocBuilder<SettingsBloc> + 6 context.watch<SettingsBloc> without buildWhen react to every setting. weak block 118 ms | normal 117 ms reaction, 8,225 builds | NEXT, outside this unit's files: needs buildWhen/select in lib/library/view/library_browser.dart:718,1124, lib/navigation/view/custom_title_bar.dart:328, lib/text_book/view/combined_view/combined_book_screen.dart:3517,3966,3990,4376, text_book_screen.dart:985, page_shape/simple_text_viewer.dart:3731,3871,4188, commentary_list_items.dart:51,260,751, commentators_tab_screen.dart:896,927, tabbed_commentary_panel.dart:232, lib/tools/view/tools_launcher_panel.dart:1117, tool_tab_screen.dart:180, lib/widgets/commentary/links_list_view.dart (5), text_display_bar_button.dart:422 … Each buildWhen must list every field its builder reads (a missed field = stale UI), so one test per builder. Biggest single item of the settings area. |
| 3 | open Library tab | 1 late full pass (~2,600 widgets of 5,246): 3 path futures + manual-reindex check call setState; `_defaultLibraryPath` is never read in build (its setState is pure waste) | normal build 26 ms, 5,246 builds | NEXT: same pattern as #1 (notifier for the location tile + the IndexingBloc tile); needs a reindent of the IndexingBloc builder block (~100 lines diff) |
| 4 | open Shortcuts tab | 6,003 widgets, max frame build 36 ms normal / 45 ms weak: all ~48 shortcut rows are built eagerly (SettingsTabScrollView = one SliverToBoxAdapter) | weak block 121 ms | REJECTED: a lazy list would break the search navigation (scrollAndHighlight needs the anchors built) |
| 5 | typing in the settings search | linear search over a few hundred entries + setState of the screen; results list is lazy | build 11-16 ms, reaction 90/109 ms | fine. The 6.6 s CPU / 22 frames in the 15 s window are the caret blink of the focused field |
| 6 | open settings, other tabs (text, tools, about, design) | 2,364-3,647 widgets, build 13-31 ms | reaction 101-139 ms weak | fine (raster-bound without GPU) |
| 7 | engine (btn-settings2): every SettingsBloc write comes back as ExternalSettingChanged through Hive box.watch → readSettings() of all keys + a full SettingsState compare; the same for every write to the app_preferences box by any feature | not measured | NEXT for btn-settings2 (lib/settings/engine) |

Ledgers: FILES.tsv (50 files, 19,974 lines; 9 yes, 6 partial, 35 no), ACTIONS.tsv (10 measured actions; handler lines in the unit's files: 328 by grep of onPressed|onTap|onSelected|onChanged|...; most are switches/dropdowns that go through the same SettingsBloc path as row 2).
Scenario: settings1_test.dart (copy into integration_test/action_probe/). Raw TSV in raw/: before-*.tsv = scout (3 launches; run 1 of before-normal had no search index and a broken switch step, ignore it), A-* = first variant (one notifier) with its own before, B-after-* = the committed variant, C-* = recheck of normal on both sides.
Tests: flutter test test/settings → 1,411 passed, 2 failed that fail on dev too here (permission tests, container runs as root). flutter analyze on the changed files: clean.

Reproduce (cloud container, see prbody/btn-harness-fix):
  git checkout origin/perf/action-probe-btn -- tool/perf_probe integration_test ; cp settings1_test.dart integration_test/action_probe/
  tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/settings1_test.dart --cpu normal --data real --runs 5 --count-builds --only 'settings tab system' --out after-normal.tsv
  tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/settings1_test.dart --cpu weak --data real --runs 5 --only 'settings tab system' --out after-weak.tsv --no-build
  (same on upstream/dev for before; note: fetch_real_library.sh --with-index, without the index the library tab never gets quiet)
  flutter test test/settings/tabs/system_settings_tab_late_rebuild_test.dart   # fails on dev: Actual <4>
