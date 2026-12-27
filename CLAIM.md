claim: qa-btn-links3
time: 2026-12-27T02:23:36Z
worker: 00-B
instructions: WORKER.md + QA.md + notes/btn.md §0 + notes/btn-links.md + prbody/btn-links3-fix VERDICT
target: perf/links-submenu-window-btn-links3 @ 936c9aab7
next: setup flutter, read notes, run tests branch vs dev
progress 2026-12-27T02:36:15Z:
wip: wip/qa-btn-links3 f796f37fb (on top of perf/links-submenu-window-btn-links3 @ 936c9aab7)
done so far:
- package tests 207/207 on branch; new tests do not compile on dev (labelFuture), panel-build test fails on dev
- QA found: childrenRefreshStream refresh that SHORTENS a windowed list while scrolled -> RangeError in _WindowedMenuRowsState.build (spacer). Fixed in f796f37fb (+test ec746ca6a, fails without fix)
- adversarial widget tests passed (pixel-equal to full build): wheel scroll after kb highlight, window shrink, Tab walk, hover+wheel per frame, late label with \n, mixed scripts. File /tmp/claude-0/qa_links3_test.dart (will go to prbody)
next: app tests branch vs dev, analyze/format/ui_lint, merge dev e0da4da24 + merge-tree vs open PRs, write prbody/btn-links3-qa
progress 2026-12-27T02:43:24Z:
wip: wip/qa-btn-links3 a1da2dc3c
done so far:
- 2nd QA find (readerA2 part, 0caf82c55): window shrunk while menu open + deferred entry arrives -> panel keeps old max height (744 in a 420 window; dev 404). Fixed a1da2dc3c (+test 1964c01b5: fails on branch w/o fix, passes on dev). dev-vs-branch hash comparison of 80 states (4 corners+center, mouse/touch, shrink, deferred, dark, second menu, dispose): identical after fix. Script /tmp/claude-0/qa_readera2_cmp_test.dart -> prbody
- package 211/211; analyze/format clean; ui_lint identical to dev; merge-tree: no new conflict vs 42 open PRs; dev e0da4da24 merges clean (no merge needed)
- running: app tests (96 files grep context_menu) branch+dev in parallel: flutter test -j 1 $(cat list) ; needs apt libgtk-3-dev
next: collect counts, write prbody/btn-links3-qa
heartbeat: 2026-12-27T02:51:47Z (loop; running app tests branch+dev)
done: prbody/btn-links3-qa b64f17927 (READY; branch perf/links-submenu-window-btn-links3 @ a1da2dc3c) 2026-12-27T02:55:51Z
