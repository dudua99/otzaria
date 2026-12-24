SCOUT DONE
Branch: none (no lib/ change). Tool repairs pushed fast-forward to perf/action-probe-btn (see "tool" below). WIP: wip/fix-btn-comm.
Base: upstream/dev b872addec. Library v44-20261218123905 (DB read-only + prebuilt index), action probe of prbody/btn-harness-fix.

Summary: no change in the commentary area clears the round24/btn rule (>= 20% AND >= 20 ms of a user action on weak) in files that are free of open PRs. The two candidates measured in detail are rejected (numbers below). The heavy costs that were found sit in files held by open PRs of others (page_shape_screen.dart #6319 #3036, simple_text_viewer.dart #8114 #7939 #3036, commentators_tab_screen.dart #8144 #8046 #7528, combined_book_screen.dart six PRs): listed under "next" with file:line, to take after those PRs are merged.

Ledgers: FILES.tsv = 57 files, 34,674 lines (unit dirs + commentary_list_base/items, tabbed_commentary_panel, commentators_selection_panel). Read: 4 files whole by me, 5 partly by me (they are in open PRs: measure only), the rest line by line by a read-only sweep (its findings are marked "sweep"; the ones I did not re-check in code are candidates, not facts). ACTIONS.tsv = 133 rows = every handler line (onPressed/onTap/onChanged/onSelected/onSecondaryTap*/onLongPress/onDoubleTap/onSubmitted/Shortcuts/Actions) in those files; 6 user actions measured in the real app (rows "measured"), the rest "not measured".

## Measured actions (real app, Linux profile build, Xvfb 1280x800, Hebrew; median [min..max])
normal (3 launches; rebuilds from the extra builds repetition):
|cpu | action | phase | n | reaction_ms | content_ms | quiet_ms | ui_block_ms | rss_mb | rebuilds |
|---|---|---|---|---|---|---|---|---|---|
| normal | open commentary panel | cold | 3 | 185 [126..189] | 185 [126..189] | - | 91 [65..132] | 906 [893..907] | 8617 |
| normal | open commentary panel | warm | 3 | 107 [83..108] | 107 [83..108] | - | 62 [54..113] | 901 [881..910] | 8617 |
| normal | choose commentator | cold | 3 | 172 [122..186] | 172 [122..186] | - | 56 [55..94] | 925 [919..937] | 10775 |
| normal | choose commentator | warm | 3 | 172 [156..184] | 172 [156..184] | 7808 [7808..7808] | 64 [59..69] | 935 [926..945] | 10775 |
| normal | all commentators | cold | 3 | 173 [169..192] | 173 [169..192] | - | 134 [90..146] | 942 [930..967] | 12758 |
| normal | all commentators | warm | 3 | 156 [136..176] | 156 [136..176] | 5320 [5320..5320] | 100 [48..126] | 951 [928..967] | 12758 |
| normal | scroll all commentators | cold | 3 | 107 [99..112] | 200 [180..206] | - | 106 [93..116] | 938 [937..952] | 7586 |
| normal | scroll all commentators | warm | 3 | 130 [128..220] | 238 [213..310] | - | 93 [57..105] | 952 [949..958] | 7586 |
| normal | open commentary tab | cold | 3 | 226 [177..249] | 226 [177..249] | - | 106 [74..114] | 990 [971..1011] | 7632 |
| normal | open commentary tab | warm | 3 | 125 [121..136] | 125 [121..136] | - | 80 [76..82] | 972 [964..986] | 7632 |
| normal | columns view | cold | 3 | 138 [130..139] | 138 [130..139] | - | 160 [133..177] | 1007 [973..1024] | 11183 |
| normal | columns view | warm | 3 | 110 [104..153] | 110 [104..153] | 8447 [8447..8447] | 161 [160..199] | 1000 [981..1011] | 11183|

weak (2 launches, 1 core at 40%, 4 GB):
|cpu | action | phase | n | reaction_ms | content_ms | quiet_ms | ui_block_ms | rss_mb |
|---|---|---|---|---|---|---|---|---|
| weak | open commentary panel | cold | 2 | 1513 [1209..1816] | 1513 [1209..1816] | 7553 [4424..10682] | 352 [190..513] | 919 [918..920] |
| weak | open commentary panel | warm | 2 | 2025 [1975..2074] | 2025 [1975..2074] | 5720 [5326..6114] | 540 [269..811] | 917 [904..930] |
| weak | choose commentator | cold | 2 | 4003 [3794..4212] | 4003 [3794..4212] | 8420 [8420..8420] | 307 [306..308] | 933 [921..946] |
| weak | choose commentator | warm | 2 | 1538 [1493..1584] | 1538 [1493..1584] | 8605 [7820..9390] | 899 [668..1130] | 948 [936..960] |
| weak | all commentators | cold | 2 | 3553 [2713..4394] | 3553 [2713..4394] | 11524 [7232..15816] | 400 [311..490] | 961 [944..979] |
| weak | all commentators | warm | 2 | 3788 [3683..3894] | 3788 [3683..3894] | 11174 [11174..11174] | 1310 [720..1901] | 947 [914..980] |
| weak | scroll all commentators | cold | 2 | 2339 [2294..2384] | 3057 [3012..3102] | 16286 [16044..16529] | 408 [201..615] | 959 [958..960] |
| weak | scroll all commentators | warm | 2 | 2022 [1928..2115] | 2787 [2696..2879] | 16007 [15752..16262] | 399 [171..627] | 949 [929..968] |
| weak | open commentary tab | cold | 2 | 2612 [2607..2618] | 2612 [2607..2618] | 12824 [12824..12824] | 660 [212..1108] | 995 [982..1008] |
| weak | open commentary tab | warm | 2 | 2153 [2015..2291] | 2153 [2015..2291] | 8891 [8030..9752] | 748 [291..1206] | 1004 [1002..1006] |
| weak | columns view | cold | 2 | 3604 [3308..3900] | 3604 [3308..3900] | 13171 [12241..14100] | 1346 [1274..1419] | 994 [980..1006] |
| weak | columns view | warm | 2 | 3508 [2920..4096] | 3508 [2920..4096] | 12413 [10950..13876] | 1144 [1012..1275] | 999 [990..1008]|
What to trust (btn.md §7): no GPU, so reaction/content on weak are mostly software raster. UI block and rebuilt widgets are the reliable columns. cpu_ms is the process tree over the 15 s window; it stays 4-9 s even when only 6-17 frames were drawn (not quiet in 15 s in almost every sample): not explained by frames; noted for btn-idle.

## Candidates
| # | candidate | file | numbers | verdict |
|---|---|---|---|---|
| A | grouping of the panel links hops to Isolate.run above 80 links (every line change with many commentators) | lib/services/commentary_service.dart:196 | 240 real 8-line windows of v44 (בראשית, שמות, ברכות, שבת, שו"ע או"ח, משנה ברורה), 146 over 80 links (median 107, p90 444, max 781): sync 0.08 ms (p90 0.13), isolate 0.55 ms total / 0.58 ms longest UI block (p90 0.84); single core: 0.06 vs 0.51 ms. Groups identical in 146/146 | rejected: < 1 ms per line change, far under 20 ms |
| B | each commentary item calls setState twice after its notes/divine-names load even when they come from the cache and change nothing | lib/widgets/commentary/panel_anchor_links.dart:375,387 | one scroll step with all commentators: 35 CommentaryContent builds for 23 items (12 extra); the rebuilt SmartTextWidget hits the render cache (same text) | rejected: estimated < 5 ms per scroll step, under 20 ms; not worth the risk of a stale anchor state |
| C | toggling ONE commentator rebuilds the whole reader (60 ReaderLineBlock / 62 SmartTextWidget of the main text; 10,775 widgets in total) | lib/text_book/view/combined_view/combined_book_screen.dart (hasCommentariesForLine/_hasCommentaries per line; reader BlocBuilder) | choose commentator: UI block 56-64 ms normal, 10,775 widgets; all commentators 100-134 ms, 12,758 | next: file held by six open PRs (#8144 #8120 #8114 #7939 #6319 #3036). The reader needs part of it (below mode, commentator anchors), so a narrower rebuild needs care |
| D | columns view (page shape) opening: longest UI block 160 ms normal, 11,183 widgets, 151 reader lines | page_shape_screen.dart / simple_text_viewer.dart | see tables | next: files in #6319 #3036 #8114 #7939 |
| E | sweep findings in page shape: a column change persists the config, Settings.changes then reloads the whole configuration and refreshes links a second time (L1046-1047 -> L407/L430/L489; unverified at runtime); getBookLinkTargetsSummary twice per column (L646 + L2673); getBookToc per pane only for the scrollbar hover label (L2941) | page_shape_screen.dart | not measured | next (#6319 #3036) |
| F | commentators tab: every selectedIndex change reloads the links of the whole chapter (up to 3000 lines) even in the same chapter (sweep, L763-772) | commentators_tab_screen.dart | not measured | next (#8144 #8046 #7528) |
| G | tzurat hadaf: highlight spec rebuilt on every bloc emission (daf_highlights.dart L1089/L1200), Ctrl+C recomputes the covered text already checked (daf_selection_actions.dart L641-661), _refreshPagesProtection setState per page turn (talmud_daf_strategy.dart L542) | lib/tzurat_hadaf (free of PRs) | not measurable here: the view-mode menu does not offer "צורת הדף" for ברכות with this data (TalmudDafAvailability needs the integrated page data, not in the v44 release download) | next: needs a machine with the daf data |

## Tool (perf/action-probe-btn, fast-forward)
perf/action-probe-btn c08c19a16 -> e03f5e4f6 (2 commits, fast-forward on top of 9e9398c50/c08c19a16); the examples fix was checked in a real launch ('choose commentator' cold: content 179 ms).
- run_action_probe.sh: I hit the same stamp bug (an edited untracked scenario reused the old binary); another unit fixed it first in 9e9398c50, so my version was dropped in the rebase.
- action_probe.dart: the builds sample logs every built widget type with its count (what an action rebuilt, e.g. 60 ReaderLineBlock for one commentator toggle).
- examples_test.dart 'choose commentator' repaired (btn.md debt of btn-comm): the selection list is lazy, so 'רש' was not on screen; the click now goes to the checkbox of a row on screen (תרגום אונקלוס על בראשית) and the expectation compares before/after.
- integration_test/action_probe/commentary_test.dart: the 6 commentary actions used here.

## Reproduce
tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/commentary_test.dart --cpu normal --runs 3 --warm 1 --count-builds --out normal.tsv
tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/commentary_test.dart --cpu weak --runs 2 --warm 1 --no-build --out weak.tsv
python3 tool/perf_probe/compare_action_probe.py normal.tsv
Candidate A: OTZARIA_BENCH_DB=<v44>/books/seforim.db flutter test btn_comm_group_bench_test.dart (file in this prbody; put it under test/zz_local, never commit it).
