READY
btn-tabs2 (24.12, worker 99-U10, continued from 99-U7's stopped run). Branch perf/tab-switch-rebuilds-btn-tabs2 @ 940b99432 on upstream/dev cd5783445, 6 commits:
  4bbfb5831 test (main body rebuilt on a switch) + d0a8dadfd fix (BlocListener instead of context.select in the body builder; lib net +1)
  ad435fbe2 test (whole strip rebuilt) + 5fe58aad2 fix (strip item kept while _tabItemInputs ==; TabThumbnailScope no longer compares a fresh closure; lib net +68)
  14da64b58 tests: every in-place value still reaches an unchanged item + 940b99432 drop a redundant input (net -3). Total lib net +66 (19 comment lines).
PR title: ביצועים: החלפת כרטיסיה אינה בונה מחדש את גוף המסך ואת כל הכרטיסיות שברצועה

Numbers (real app, v44, probe 68c650bb3, alternating launches; raw TSV + medians in this branch):
| | before | after |
|---|---|---|
| rebuilt widgets per switch, 3 / 15 / 40 tabs | 4,291 / 4,302 / 6,846 | 3,441 / 2,766 / 3,757 |
| weak, switch 15 tabs warm: max_build / ui_cpu / ui_block ms | 174 / 1,075 / 273 | 106 / 738 / 222 |
| weak, switch 3 tabs warm: max_build / ui_block ms | 184 / 296 | 117 / 253 |
| normal, switch 15 / 40 tabs warm: ui_block ms | 100 / 123 | 63 / 84 |
| normal, switch 3 tabs (separate A/B, 4+4): ui_block cold / warm | 55 / 49 | 48 / 43 |
Win rule met: ≥30% fewer rebuilt widgets with 15 tabs (-36%); weak max_build -36..-39%. RSS unchanged (±5 MB; launch-to-launch noise ±20 MB).
Caveat: normal launches base 1-2 and branch 1 overlapped my related-suite run; normal-clean.md (without them) gives the same picture.

Stale-state audit (the main danger): STALE-AUDIT.md — every value the tab item reads is in the input record, read live from the bloc in callbacks,
listened to by its own widget, or an inherited lookup on the title bar context (didChangeDependencies -> _dependencyGeneration). Test per in-place value;
mutation check: removing any one input fails a test. OpenedTab has identity ==.
Tests: 49 related test files, -j 1: branch 1,102 pass / 0 fail, base 1,092 / 0 (+10 new). analyze/format clean, ui_lint exit 0 no new.
Conflicts: merge-tree clean with #7417 #8104 #8156 #8157 (same files) and the other open PRs of notes/btn.md §9.
Ledgers: FILES.tsv / ACTIONS.tsv (btn-tabs rows updated; the strip/main-window files read in the parts listed). Question 3: Q3.md (move tab 8,208 -> 7,344 rebuilt, pin 1,450 -> 521; no time change beyond noise).
Not done: workspace switch, tab search, restore with 15 tabs, close others (not measured); reading_screen TickerMode/MediaQuery of both tabs (question 1 rest).
Open: lib net +66 > +40 — the two halves are independent: d0a8dadfd alone (+1) can go first if the maintainers find the strip part too big.
