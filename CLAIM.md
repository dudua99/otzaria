claim fix-re8535
time: 2026-12-30T15:54:22Z
worker: 99-U7
instructions: WORKER.md + FIX.md + notes/pal30.md section re8535
---
2026-12-30T15:58:48Z progress
wip: wip/fix-re8535 096308fea
done so far: branch fix/alt-toc-lazy-semantics-5994b = upstream/dev 1276864e5 + cherry-pick of 4f3cf8fca..1ab625a9a (clean) + new test test/text_book/view/alt_toc_sidebar_far_heading_test.dart (697 roots, 0/3/40/200 children, deep target 692/181).
next: run that test on this head (must fail), then replace the list in tree mode by ScrollablePositionedList with a row per root (index jump, as the search mode of this panel already does), drop _jumpTowardEntry; then keyboard focus by model (part A).
---
RESUMED by 99-U7 at 16:25Z (the clock was misread; the run continues on part A).
wip: wip/fix-re8535 @ 2704d5faa (= branch fix/alt-toc-lazy-semantics-5994b, NOT pushed under that name yet)
instructions: WORKER.md + FIX.md + notes/pal30.md section re8535
done so far:
- Branch = upstream/dev 1276864e5 + clean cherry-pick of the closed branch 4f3cf8fca..1ab625a9a (6 commits) + 3 new commits.
- New test test/text_book/view/alt_toc_sidebar_far_heading_test.dart: 160 roots with 0/3/40/200 children by turns (about 9,700 headings; 697 roots made the widget test run more than 5 minutes), deep target "סעיף 156/181" inside a branch of 200. Tests: (1) expand all, then reading moves to the target: shown and selected; (2) branches closed: same; (3) after a manual scroll to the top of the list, reading moves away and back: shown again.
  On the closed head c2bbbc3e1: 1 pass, 2 FAIL (1 and 3). On upstream/dev: 1 and 2 pass (test 1 takes 91 s on dev = the #5994 slowness); 3 not re-run on dev after the helper fix (it failed only in the helper, which now looks for the Scrollable inside NavTreeFocusGroup).
- Part B FIXED (2704d5faa): tree mode uses ScrollablePositionedList (same package and pattern as the search mode of this panel) with scrollController: _sidebarScrollController (the centering code is unchanged) + itemScrollController _treeScrollController; when the row is not built, jumpTo(index: _rootRows[root]); the root item builds its whole visible subtree, so the next frame centers the row. _jumpTowardEntry removed; _rootOf added. Retry: at most 2 frames. All 3 new tests + alt_toc_sidebar_lazy_test pass on the branch.
- test/text_book/view/ whole folder on the branch: cut by my 10-minute timeout at +1940 -0 (2 "loading [E]" = files still loading when it was killed). Base not run yet.
next:
1. Part A (keyboard by model): after a manual scroll the active row may be unbuilt; arrow down from the search field (NavPanelCollapsibleSearch, onArrowDown is null when not searching -> directional focus) and Tab enter the NavTreeFocusGroup (OrderedTraversalPolicy; the selected NavTreeTile has order -1) and must land on the ACTIVE heading as on dev. Idea: when focus enters the group and the active entry has no context, jumpTo(index: _rootRows[root]) and request focus on its tile after the frame (FocusNode per entry or the tile's focus node via _itemKeys). Arrows at the cache edge: compare with dev key by key (dev builds everything). Search mode already moves by model (_moveHighlightedMatch + _searchScrollController): reuse.
2. Tests for A first (they must fail on 2704d5faa and pass on dev), RTL, chips mode, expanded/collapsed.
3. Measure semantics nodes per scroll again (closed PR: 21,129 -> 32) and opening the panel / expand all.
4. Full test/text_book/view on branch and base with -j 1 (takes more than 10 minutes), dart format/analyze/ui_lint, merge-tree with the open PRs, then BODY/VERDICT -> prbody/re8535-fix.
Size so far: lib +17 -59 net vs the closed branch; A estimated 40-80 more lines in alt_toc_sidebar_view.dart.
---
2026-12-30T16:37:41Z progress: A fixed too (6d4e4995c, KeepAlive of the active/focused root + _activeChanged). wip/fix-re8535 @ 6d4e4995c. Running alt_toc_sidebar_* tests on branch and base (/tmp/w/cmp.sh).
---
2026-12-30T16:56:52Z done: prbody/re8535-fix 62f3369, branch fix/alt-toc-lazy-semantics-5994b @ 6d4e4995c
