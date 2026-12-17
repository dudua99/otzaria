claim fix-7625 — worker 00-A
2026-12-17T20:02:37Z claimed: feature #7625 (search nav pane click = scroll, not filter) per FIX.md + notes/7625.md -> prbody/7625-fix
instructions: FIX.md + notes/7625.md
wip: wip/fix-7625 (not yet)
done so far:
- claimed
next: setup flutter, read search_navigation_tree.dart, write failing test
2026-12-17T20:09:30Z progress: design = click on a category/book inside the current filter (with engine count>0) scrolls results to its first result (SearchBloc.firstLoadedResultIndexIn + TantivySearchResultsState.scrollToFacet, loads pages until found); else old SetFacet. Fix patch drafted (lib only, analyze clean), next: failing test, then commit to wip/fix-7625
2026-12-17T20:24:07Z progress: test file test/search/search_tree_click_scrolls_results_test.dart written (3 tests: scroll loaded / load-more then scroll / outside filter still SetFacet); first flutter test run building native assets (needs apt libgtk-3-dev). Not yet pushed to wip.
2026-12-17T20:37:41Z progress: wip/fix-7625 83707eb56 (test 0af3af1e2 fails on dev 2/3, passes on fix 3/3). running: flutter test -j 1 $(cat /tmp/T.txt) on branch (/tmp/branch.log) and base worktree ../base (/tmp/base.log). next: counts, analyze/format/ui_lint, merge-tree vs open PRs, real shots per notes/linuxshots/SHOTS.md, prbody
2026-12-17T20:43:21Z progress: lint/format/analyze clean, ui_lint --check ok, merge-tree vs 65 open PRs: no new conflict. running: unit suites (/tmp/branch.log, /tmp/base.log); real shots env built (WPE SDK + lunar libs + libjpeg62, library v41 + index), BEFORE run: bash ~/work/run.sh before (worktree /home/user/shots @ upstream/dev, test integration_test/shots_7625_test.dart local). next: AFTER = cherry-pick 0af3af1e2 83707eb56 in /home/user/shots, run.sh after, compose, push qa-shots/7625-real + prbody
heartbeat: 2026-12-17T20:52:44Z (loop)
2026-12-17T21:02:03Z done: prbody/7625-fix 4dea766c81362b1d5319848076181a1ebe9e4168 (READY; branch feat/search-nav-scroll-7625 83707eb56; shots qa-shots/7625-real 346dd4664)
