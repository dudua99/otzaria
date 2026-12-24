# btn-tabs2 — a tab switch rebuilds 4,291 widgets with 3 tabs and 9,177 with 40 (24.12, coordinator)

Continues btn-tabs (`git show origin/prbody/btn-tabs-fix:VERDICT.md`; its scenario tabs_test.dart is there). Rules: notes/round24.md, notes/btn.md
(section 0 QUALITY FIRST, section 7 the tool). Switching tabs is one of the most frequent actions: the budget is a UI block < 50 ms on weak; today
126 ms (3 tabs) to 313 ms (40 tabs). Three questions, in this order:

## 1. Where do ~3,900 of the 4,291 widgets come from? (the first scout explained only the strip: ~132 per tab)
The tab views are cached (`_cachedTabView`), so a switch between two books that are already built should rebuild almost nothing in them. Count the
rebuilt widgets by type and by the nearest known ancestor (probe diff in prbody/btn-reader-fix:probe-local.diff counts by type). Suspects:
- lib/tabs/reading_screen.dart:612-660: `TickerMode(enabled: i == validIndex)` and `_BackgroundTabMediaQuery(frozen:)` change for BOTH the old and
  the new tab → everything under them that depends on `TickerMode.of/valuesOf` or on MediaQuery is rebuilt. The reader asks
  `TickerMode.valuesOf(context).enabled` inside the big builder (combined_book_screen.dart buildOuterList, _buildPreviewList) only to choose
  `cacheExtentScreens` → the whole list widget is rebuilt in both tabs. A narrow `Builder`/child for that one value keeps the rest.
- The OLD tab: work for something that is no longer shown. Everything there that is not needed is step 1 of the ladder ("do not do it").
- Toolbar, side panes, commentary pane, plugin highlights, `TourTargetsScope(enabled:)`, navigation bar, window title, focus requests.
- The new tab, first switch after a restore (not built yet) is another case: report it apart from the switch between two built tabs.
`MediaQuery.of(context).size` at 610 depends on every MediaQuery field (`sizeOf` depends on the size only) — check if it matters.

## 2. The strip: all tabs are rebuilt for a change of the current one
lib/navigation/view/custom_title_bar.dart (627, 961, 1028 → `_buildScrollableTabsArea` → `_buildTab`). No open PR touches this file.
Not a cache. The clean way: one tab = its own widget with a small immutable record of what it shows (title, icon, pinned, selected, neighbour
selected for the divider, width, multi-selected, hover owned by the item's own State), made by the parent; the item's subtree is rebuilt only when
the record changed (`==`), e.g. a StatefulWidget that keeps its built child while the record, theme and settings are equal, or split so that the
selection-dependent part is a narrow builder. Mutable fields of OpenedTab (title, isPinned) are READ when the record is made, so a change of them
with `updateCounter` still arrives. Do it only if every input is proven with a count test + a "it does update" test: title change, pin, hover,
selection, multi select, width/resize, theme, settings, drag and reorder, close button, workspace change, tool tab, split tab, preview tab.
The picture must be identical (existing goldens untouched).

## 3. Not measured by btn-tabs — measure now
Workspace switch, tab search, reorder by drag, split/side by side, restore after launch with 15 tabs, close others. Read the files that FILES.tsv marks
"partial"/"no" and complete both ledgers.

Open PRs in this area: #8104 and #7417 (lib/tabs/reading_screen.dart) → stay out of their hunks (`gh`-less: patches are in notes/in or fetch
`refs/pull/N/head` from the upstream repository).
Win threshold: ≥20% and ≥20 ms of the UI block on weak for the switch with 3 or 15 tabs, or ≥30% fewer rebuilt widgets with 15 tabs. Two commits
at least (question 1 and question 2 apart). Branch `perf/tab-switch-btn-tabs2`, prbody/btn-tabs2-fix.

24.12 14:05: the weak profile was wrong until now → read section 11 of notes/btn.md, merge perf/action-probe-btn (>= 68c650bb3) and measure weak again, before and after.

## HANDOVER 24.12 14:45 (the run was stopped by the 5-hour usage limit; its container is gone, only what is pushed exists)
Done, do not repeat: wip/fix-btn-tabs2 @ 165d53b40, 4 commits (main body no longer selects currentTab; strip keeps unchanged items; TabThumbnailScope notify).
Related tests (63 files): branch 1,443 pass, base 1,437 (6 new). analyze/format/ui_lint clean, merge-tree with #7417 #8104 clean.
Rebuilt widgets per switch in the real app (first launches), dev -> branch: 3 tabs 4,291 -> 3,441; 15 tabs 4,302 -> 2,766; 40 tabs 6,846 -> 3,757.
UI block was noise (64->74, 73->43, 86->104 ms, n=3-5). Left: (1) normal 5 launches each + weak with probe >= 68c650bb3 (max_build_ms, ui_cpu_ms decide);
(2) stale-state audit, the main danger of this change: list EVERY value the tab builder and its callbacks read (icons, loading mark, plugin tool icon, twin mark, pinned,
combined tab titles, tooltip, selection, drag, close button, text scale, theme, language, density, fullscreen) and prove for each: in `_tabItemInputs`, read live, or
through didChangeDependencies; a test per value that changes in place; (3) push to perf/tab-switch-rebuilds-btn-tabs2, prbody/btn-tabs2-fix.
