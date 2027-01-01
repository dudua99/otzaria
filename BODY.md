# pairs0101 — our open PRs against each other (01.01.2027)

Base: upstream/dev `1eb40eb62` (2027-01-01 07:22Z). 39 open PRs of dudua99 (search API, not draft). Heads: `HEADS.txt`.

## Method
1. Each PR head was merged with dev (`git merge-tree --write-tree`) and turned into a synthetic commit on dev. So only what the PR itself brings counts, not the age of its base.
2. Every pair (39*38/2 = 741): `git merge-tree --write-tree --merge-base=dev synA synB`. 131 pairs share at least one file; `TABLE.tsv` lists them.
3. Every clean pair that shares a **lib/** file (24 pairs): a merge commit of the two, checked out, `flutter analyze --no-pub` (Flutter 3.50.1, as in CI), compared with dev.
4. dev alone: 1 issue, `test/tzurat_hadaf/daf_selection_actions_test.dart:275 DafBookLayout.pairs` (the known one, notes/jan01.md).

Script: `run.sh` + `analyze.sh`; raw results: `pairs.tsv`, `analyze.tsv`, `dev.tsv`.

## Results

### Conflicts between two of our PRs (real, after both are merged with dev)
| pair | file | goes first | why |
|---|---|---|---|
| #8661 x #8510 | lib/tzurat_hadaf/view/talmud_daf_view.dart | **#8661** | #8510 (move only) moves `TalmudDafPagerState` (2,167 lines) to talmud_daf_pager*.dart; #8661 adds `hasDafPages:` in the pager commands and 4 lines in `_stepBy`. #8661 is labeled אושר לבדיקה and is 7 lines in that file; redoing a pure move is cheaper than redoing a fix. |
| #8649 x #8510 | same file | **#8649** | #8649 adds `completeReportSources` and `requireComplete` to `_selectedSources` (10 lines), also אושר לבדיקה. Same reasoning. |

#8661 x #8649 with each other: clean, analyze clean. After both are in, #8510 must redo the move of talmud_daf_view.dart on the new dev (the two hunks go to lib/tzurat_hadaf/view/talmud_daf_pager.dart).
Also: Y-PLONI's open #8584 conflicts with #8510 in the same file (checked too, not ours) — one more reason #8510 goes after the daf fixes.

### A PR that conflicts with dev itself
**#8620** (label ממתין, base 87075345d of 30.12): conflicts with dev in splited_view_screen.dart, talmud_daf_strategy.dart, side_pane_specs.dart and two tests, caused by dev commits 6cb7e082a (side handle for the commentaries pane), e6f8f5095 (pane width limits), 25c6254d8/ea68cf8f8 (#8633). Its pairs cannot be judged before a rebase. After the rebase it must be checked again against #8510 (talmud_daf_view.dart, #8620 changes 124 lines there -> will conflict with the move) and #8144 (splited_view_screen.dart). Against #8676, #8661, #8649, #8613 the raw heads merge cleanly.

### Shared files, no conflict
- 24 pairs with a shared lib file: all merge cleanly and `flutter analyze` shows **no new issue** compared with dev (list in TABLE.tsv, column analyze_after_merge).
- 14 PRs (8510 8678 8684 8685 8686 8691 8692 8693 8696 8697 8698 8699 8700 8701) carry the same one-line dev repair of daf_selection_actions_test.dart (`DafBookLayout.cover`); the blob is identical in all of them and identical to the line in #8584, so the order does not matter. #8649 does NOT carry it (it adds a test in the same file) — alone it still shows the dev error; merged with any of the others it is fine.

### Order (where it matters)
1. #8661 and #8649 before #8510.
2. #8620: rebase on dev first, then before #8510.
3. Where a small fix and a big PR share a file and merge cleanly both ways (#8678 perf round with 8701 8686 8677 8676 8661 8649 8588 8440 8322 7939; #8510/#8693 with 8700 8697): no technical order; the small fix first is the cheaper way if a later dev change forces one to be rebased.
4. All other pairs: any order.

No push to any PR branch, no comments.
