SCOUT DONE
btn-tabs (24.12, worker 99-U7). No branch: nothing in this area is both worth it and safe enough for a PR now. Base upstream/dev b872addec.
Tool: action probe from perf/action-probe-btn (uncommitted in the worktree), real library v44 (fetch_real_library.sh, no index), profile build, Xvfb.
Scenario: tabs_test.dart (this branch): switch / close / reopen-closed with 3, 15 and 40 real text tabs (41 books spread over the library; background tabs not loaded, as after a restore).
normal = 2 launches x (cold + 2 warm), weak = 1 launch x (cold + 2 warm), each with one extra rep counting rebuilt widgets. Raw: normal.tsv, weak.tsv, normal-close.tsv, weak-close.tsv.

| action | tabs | rebuilt widgets | UI block normal ms (median) | UI block weak ms (median) |
|---|---|---|---|---|
| switch tab | 3 | 4,291 | 43 | 126 |
| switch tab | 15 | 5,141 | 75 | 113 |
| switch tab | 40 | 9,177 | 101 | 313 |
| close tab (the X) | 3 | 3,133 | 42 | 147 |
| close tab (RemoveTab, as the X) | 15 | 3,301 | 42 | 357 (116..598) |
| close tab (RemoveTab, as the X) | 40 | 5,774 | 55 | 261 (cold 295) |
| reopen closed tab | 3 | 8,422 | 71 | 320 (one rep 526) |
| reopen closed tab | 15 | 10,246 | 82 | 123 |
| reopen closed tab | 40 | 13,962 | 82 | 199 |
reaction/content ms (normal 100-200, weak ~2,000) are software drawing (llvmpipe, no GPU), not the app: ignored, per notes/btn.md §7.

Close also grows with the tab count (3,133 → 5,774 rebuilt widgets for 3 → 40 tabs): same strip rebuild.

Candidate found (NOT done, "next"):
1. Tab switch rebuilds every tab of the strip. Rebuilt widgets grow ~132 per extra tab ((9,177-4,291)/37); on weak the UI block of a switch goes from ~126 ms (3 tabs) to ~313 ms (40 tabs).
   Where (code): lib/navigation/view/custom_title_bar.dart — the three BlocBuilder<TabsBloc> (lines 627, 961, 1028, buildWhen TabsState.changedBesidesActivePane) rebuild _buildScrollableTabsArea → _buildTab for ALL tabs on every currentTabIndex change; plus ~7 wrapper widgets per tab in lib/tabs/reading_screen.dart:612-660 (the tab views themselves are cached).
   Why not now: a tab item depends on its selection, its neighbours (leading divider), the selected tab's wider width (_tabContentWidth), hover state, theme/settings and on MUTABLE fields of OpenedTab (title, isPinned). Skipping unchanged items needs either a widget cache keyed on all of these (Y-PLONI rejects caches that can go stale, QA.md item 8) or splitting each item into its own selector-driven widget: a structural change of a 2,000-line file, not a ≤40-line safe win. It needs its own unit with a count test per input (title change, pin, hover, width, theme).
   Worth it only for users with many tabs (≥15); with 3 tabs the strip is ~9% of the switch rebuild (3 x ~132 of 4,291).
2. Reopen closed tab rebuilds the whole reader of the restored tab (~4,000 widgets over a switch) — expected: the reader is a new mount; nothing to remove.

Checked and fine (not candidates):
- Switch saves only the current index (_saveCurrentTabIndex), not all tabs; close/reopen saves coalesce (_scheduleSave/_drainSaves). DB reads during these actions: read_kb 0 (warm).
- Keyboard: KeyboardShortcuts early/late handlers per key-down do ~25 map lookups + string matches of the 22 shortcut settings: microseconds; no I/O.
- Pattern 1 (tabs_bloc _resolveTextTabLocationTitle) belongs to btn-toc (QA'd there).
Ledgers: FILES.tsv (57 files, 17.5k lines: only the hot paths were read line by line — marked "partial"/"no (time)" honestly), ACTIONS.tsv (95 rows: 60 handler sites + 22 shortcuts + the measured actions are in the table above; unmeasured rows say so).
Not measured (time): workspace switch, tab search, reorder, split/side by side, restore after launch, close others. The scenario file makes each a few lines.
