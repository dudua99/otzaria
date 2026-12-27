claim: qa-8142b
time: 2026-12-27T06:36:02Z
worker: 00-D
what: independent QA of prbody/8142b-fix (fix/history-same-place-focus-8142 @ f2c003997) per QA.md
instructions: QA.md + queue row 8142b qa + notes/ms27.md 8142b

heartbeat: 2026-12-27T06:46:18Z
wip: wip/qa-8142b 7597c2d98
done so far:
- reproduction tests fail on dev 5d32e38bf (2), pass on branch
- found regression: entry's own slot tab later in order lost to an earlier other-slot tab showing the place (own QA tests); fixed with _isSlotOpen + regression test (fails on f2c003997, passes now) -> 7597c2d98 on wip
next: related tests branch vs base (test/history test/tabs test/bookmarks), analyze/format/ui_lint, merge-tree vs open PRs, push to fix/history-same-place-focus-8142, write prbody/8142b-qa

done: prbody/8142b-qa 8b8f557 (branch fix/history-same-place-focus-8142 @ 7597c2d98) 2026-12-27T06:56:31Z
