claim: fix-speed67
time: 2027-01-01T09:16:11Z
worker: 00-A
what: perf (notes/jan01.md speed67): 16 builders without buildWhen (last lines of prbody/speed62-fix TABLE.tsv), base perf/settings2-0101
instructions: FIX.md + notes/jan01.md speed67 + notes/dec31.md + notes/round29.md perf29 rules
wip: wip/fix-speed67 (none yet)
done so far:
- claimed
next: read TABLE.tsv of speed62, rules; branch perf/settings3-0101 from perf/settings2-0101
heartbeat: 2027-01-01T09:17:39Z
done so far:
- branch perf/settings3-0101 from origin/perf/settings2-0101 da076c0f1 (local)
- builders without buildWhen (16 of speed62 list): links_list_view 1066 1090 1186 1221 1394; combined_book_screen 3998 4450; simple_text_viewer 3745 3888 4204; page_shape_screen 3377; talmud_daf_strategy 911; tabbed_commentary_panel 232; commentators_tab_screen 897 928; pdf_commentary_panel 2052; pdf_search_screen 1559 1707; text_book_search_screen 1097 1110
- none of the 22 skipped fields is read in these files (grep)
next: counting test + change per file, starting links_list_view (harness: test/widgets/commentary/commentary_read_recovery_test.dart)
heartbeat: 2027-01-01T09:22:33Z
- DONE links_list_view: 89c0d06cb test + 8ee66dc7b change (574 -> 0 / 14 saves), on wip/fix-speed67; helper test/test_helpers/reader_settings_rebuilds.dart
next: text_book_search_screen (harness test/text_book/view/text_book_search_content_cache_test.dart), then pdf_search_screen, commentators_tab, tabbed panel, combined, pdf_commentary, simple_text_viewer, page_shape, talmud_daf
heartbeat: 2027-01-01T09:27:05Z
- DONE text_book_search (1386->0), pdf_search (1064->0), tabbed_commentary_panel (6132->0); all on wip/fix-speed67
next: commentators_tab_screen (2), combined_book_screen (2), pdf_commentary_panel, simple_text_viewer (3), page_shape_screen, talmud_daf_strategy; then related tests branch vs base, analyze, ui_lint, merge-tree, TABLE/BODY/VERDICT
heartbeat: 2027-01-01T09:31:48Z
- DONE commentators_tab (4774->0), combined card+_inTextColumn (5292->0); on wip/fix-speed67
next: pdf_commentary_panel, simple_text_viewer (3), page_shape_screen, talmud_daf_strategy; then related tests branch vs base etc.
heartbeat: 2027-01-01T09:35:13Z
- DONE pdf_commentary_panel (1246->0), simple_text_viewer (6398->0)
next: page_shape_screen 3377, talmud_daf_strategy 911; then related tests branch vs base etc.
heartbeat: 2027-01-01T09:37:36Z
- DONE page_shape_screen _CommentaryPane (38276->0)
next: talmud_daf_strategy 911; then related tests branch vs base etc.
heartbeat: 2027-01-01T09:40:28Z
- DONE talmud_daf_strategy (2758->0). All 19 builders done, 20 commits on wip/fix-speed67
next: related tests branch vs base (perf/settings2-0101 da076c0f1), flutter analyze, ui_lint, merge-tree, TABLE/BODY/VERDICT, branch perf/settings3-0101
heartbeat: 2027-01-01T09:44:02Z
- final branch perf/settings3-0101 @ efd7f7222 = perf/settings2-0101 + 14 commits (7 pairs). LEFT OUT (new conflicts): pdf_search_screen (PR #8693 rewrites SearchResultTile), tabbed_commentary_panel + talmud_daf_strategy (PR #8606 moves/removes the builders); their commits stay on wip/fix-speed67
- merge-tree final: clean vs dev 32216a1b2, no new conflict vs 82 open PRs, clean vs perf/round-0101 refactor/round-0101 refactor/split-round-0101
- RUNNING: flutter test -j 2 test/text_book test/settings test/widgets/commentary test/tools/dictionary test/pdf_book test/tzurat_hadaf in /home/user/final and in base worktree (origin/perf/settings2-0101)
next: counts, analyze, ui_lint, TABLE/BODY/VERDICT
heartbeat: 2027-01-01T09:55:37Z (suites running: branch +2543, base +2960; analyze clean, ui_lint --check 0 new; TABLE.tsv drafted)
heartbeat: 2027-01-01T10:13:08Z (suites still running, ~+7350)
done: prbody/speed67-fix 2c4de26f6 (READY, perf/settings3-0101 @ efd7f7222; 3 places left out for open PRs #8693 #8606, pairs on wip/fix-speed67) 2027-01-01T10:22:52Z
