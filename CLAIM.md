time: 2026-12-31T19:35:27Z
worker: 00-B
instructions: FIX.md + notes/dec31.md section rebase33
plan: rebase PR #8144 and #7417 heads on newest upstream/dev into wip/rebase-8144, wip/rebase-7417 (no push to PR branches); compare diffs; related tests.
next: fetch PR heads
wip: wip/rebase-8144 3f217aee9, wip/rebase-7417 16ed11c82
done so far:
- both rebased on upstream/dev 7c7efc06c without conflicts; +/- lines of the PR diff identical before/after (8144 commit 2 differs only in context: dev added _preserveReaderItems=false in CombinedView.didUpdateWidget)
next: flutter analyze on both; related tests on both + dev (worktree ../base)
