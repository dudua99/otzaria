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
