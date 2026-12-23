claim: qa-8022u
time: 2026-12-23T07:39:08Z
worker: U10
what: independent QA of prbody/8022u-fix (feat/book-bookmark-last-position-7985-r23 @ fb881c79e)
instructions: QA.md + notes/pr23.md section 8022u
wip: none
next: fetch branch, verify rebase/range-diff, run tests, edge cases
done so far:
- 07:44Z rebase/range-diff OK; found: PDF open in 2 tabs → book bookmark in active tab's pane focuses the FIRST tab (test failed Expected 1 Actual 0). Pushed 08f21e5c4 (test) + 3139592c0 (fix: with onOpenPosition stay) to feat/book-bookmark-last-position-7985-r23
next: suites branch vs base, analyze/format/ui_lint, merge-tree, prbody/8022u-qa
heartbeat: 2026-12-23T07:59:37Z (loop, running 91-file suite branch then base)
done: prbody/8022u-qa 639e13ebb5528fe59df5f8efe8477ca77ccb1e43 (2026-12-23T08:13:03Z) READY, branch head 3139592c0
heartbeat: 2026-12-23T08:14:40Z (loop, running 91-file suite branch then base)
