claim: qa-8141 at 2026-12-27T05:23:06Z by worker 00-B
what: independent QA of prbody/8141-fix (fix/find-ref-heading-definite-article-8141), rebased on current upstream/dev, new random query set
instructions: QA.md + QUEUE row 8141 qa
wip: wip/qa-8141 (none yet)
next: setup flutter, rebase branch on upstream/dev
heartbeat 2026-12-27T05:31:37Z: branch test fails on dev (2) / passes on branch; merged upstream/dev 5d32e38bf locally (merge commit, not pushed yet); v44 db downloaded (sha ok) to /tmp/v44; harness = origin/wip/fix-findref-verify:fv_harness_test.dart
next: own random query set, dev vs branch findRefs diff
heartbeat 2026-12-27T05:37:14Z: wip/qa-8141 @ a35f4b042 (merge dev + QA test + QA fix: ה-variant skipped when it is a word of the title heading). v44 1563 own queries in /tmp only (will push to wip/qa-8141-data). Running 181 related test files on branch + base (flutter test -j 1 $(cat tests list)).
next: counts, analyze/format/ui_lint, merge-tree vs open PRs, push branch, prbody/8141-qa
done: prbody/8141-qa 9a28760 (branch fix/find-ref-heading-definite-article-8141 @ a35f4b042) 2026-12-27T05:54:18Z
