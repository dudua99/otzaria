NOT READY
OWNER DECISION: deterministic win on the normal machine only — reader lines are no longer rebuilt when a side pane opens/closes or its edge is dragged (rebuilds -20..-48%, ReaderLineBlock 168-488 -> 0-1, normal UI-thread CPU -19..-39%), but on weak every time (reaction, UI block, UI CPU, process CPU) stays within noise; notes/btn.md §5 counts a win only on weak. Branch perf/side-pane-reader-rebuild-btn-nav2 @ d04065d5c (4 commits on upstream/dev 321f6da86: test 9b543ddcb, fix A a64f2b682, fix B cbdc97a11, headings d04065d5c). merge-tree with upstream/dev 50143c7e2: clean.
PR title (if the owner wants it): ביצועים: פתיחת חלונית צד או שינוי רוחבה אינם בונים מחדש את שורות הקורא

btn-nav2 — continued from 99-U7 (scout) and 99-U9 (fix + normal/weak/commentary numbers, log claim-old/fix-btn-nav2-2412-3) per HANDOVER 24.12 20:15; this run (99-U1) did the one missing pair (weak 'drag nav panel edge') and wrote the result.

## What the change is
combined_book_screen.dart only (+95 -88, mostly moving the same code inside):
(A) buildOuterList no longer clears `_readerItems` when only `showLeftPane` changed (no item reads it); every other state change clears as before.
(B) line item and section headings: BlocBuilder<SettingsBloc> outside builds the line column once; the LayoutBuilder inside only re-wraps it in Center/ConstrainedBox
(resolveTextColumnMaxWidth). A width change re-lays out the same widgets instead of re-creating ReaderLineBlock/SmartTextWidget for every built line (incl. 1.5
screens of cache extent before and after).

## Numbers (real app, Linux profile, v44, probe perf/action-probe-btn @ 68c650bb3, בראשית combined view; medians)
| action | machine | metric | before | after |
|---|---|---|---|---|
| open nav panel | normal 5 launches | rebuilds / ReaderLineBlock | 15,756 / 198 | 12,614 / 0 |
| | | ui_cpu | 751 ms | 607 ms (-19%) |
| | | reaction | 114 | 109 (noise) |
| | weak 5 launches, warmed | rebuilds / ReaderLineBlock | 14,912 / 168 | 12,487 / 0 |
| | | ui_cpu / cpu (builds phase) | 627 / 6,710 | 726 / 7,560 (+16% / +13%, within noise; cold phase +1% / +1%) |
| toc jump | normal 5 | rebuilds | 13,431 | 13,431 (unchanged) |
| open commentary panel | normal warmed | rebuilds / ReaderLineBlock | 8,641 / 163 | 6,647 / 0 |
| | | ui_cpu pooled | 485 | 268 (a CPU tail appears on both sides) |
| drag nav panel edge (40 width changes) | normal 5x3 | rebuilds / ReaderLineBlock | 15,008 / 488 | 9,082 / 1 |
| | | ui_cpu pooled | 1,337 ms | 811 ms (-39%); frames 28 = 28 |
| | weak 2 launches --count-builds (this run) | rebuilds | 13,262 / 12,479 | 7,175 / 6,325 (-48%) |
| | weak 5x3 (this run, same container both sides) | ui_cpu cold / warm / pooled | 829 / 642 / 670 | 795 / 672 / 782 |
| | | ui_block pooled / max build pooled | 97 / 17 | 108 / 12 |
| | | process cpu pooled / reaction pooled | 8,310 / 124 | 8,590 / 130 |
| | | frames | 27 | 26 |
Noise of the tool (btn-harness VERDICT): ~15% per metric, 27% for the longest UI block, 5 launches a side. The weak profile here has no GPU: llvmpipe raster runs
in the same 40% core and dominates every frame (max raster ~120-140 ms), so a saving of ~6,000 widget builds over 40 frames does not show in weak times.
(99-U9's weak 'after' pair on another container: ui_cpu pooled 585 vs this run's before 670 — machine-to-machine difference, not used.)

## Quality
Same widgets, same order, same scroll position: the width still comes from resolveTextColumnMaxWidth on the same inputs; only the wrapping order changed. Frames equal
(28 = 28 normal). No item of the reader list reads showLeftPane (grep in combined_book_screen.dart: the only use is the new copyWith). RSS unchanged.
Not proven here: before/after screenshots of the pane open/drag (no frame order changed; the coordinator may want them before a PR).

## Tests (99-U9, unchanged branch)
test/text_book/view/combined_view/side_pane_rebuild_test.dart: SmartTextWidget builds on pane toggle / width change: dev 49 / 49 (20 visible), branch 0 / 0; fails on dev 2 of 3.
91 test files importing the reader screens (-j 1): branch 1,158 pass / 0 fail; base 1,156 / 2 (the 2 new tests). analyze, format clean; ui_lint 0 new.
merge-tree vs #8144 #8120 #8114 #7939 #6319 #3036: no new conflict (99-U9); vs upstream/dev 50143c7e2: clean (this run).
Not tested here: the full suite (runs in CI).

## Ledgers
FILES.tsv = btn-nav's 24 rows + combined_book_screen.dart (read in the reader-list parts only). The 15 files btn-nav read only in part were NOT read further in
btn-nav2, and the ~13 actions judged by code only were NOT probed (rows marked "btn-nav2: ... (next)"): this unit went into the pane-open cost instead (N3 of
btn-nav, 21,566 widgets). ACTIONS.tsv = btn-nav's 17 rows + N18 (open commentary panel) + N19 (drag nav panel edge). Rows: 19; next for a later unit: N5, N7-N10,
N13 (after #8046), the 15 partial files.

## Reproduce
worktree of the branch + `git checkout 68c650bb3 -- tool/perf_probe integration_test` + nav_test.dart / commentary_test.dart from here into integration_test/action_probe/;
before = `git checkout 321f6da86 -- lib`. tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/nav_test.dart --cpu weak --runs 5 --warm 2
--only 'drag nav panel edge' --out x.tsv ; python3 cmp.py before.tsv after.tsv 'drag nav panel edge'.
