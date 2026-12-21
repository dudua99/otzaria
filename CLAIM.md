claimed: 2026-12-21T19:55:27Z worker U10
item: QA of 7968 (settings search entry for commentators-panel-on-open switch)
instructions: FIX.md + notes/7968.md
wip: wip/fix-qa-7968 (none yet)
next: read notes, reproduce on dev
heartbeat: 2026-12-21T19:59:52Z
worktree: ../qa7968 at origin/fix/settings-search-commentary-panel-7968 ce33d094c (no new commits from QA so far)
done so far: root cause 5826c9d4d confirmed; fail-on-base 0/-5 vs branch 5/5; generators up-to-date (index + l10n catalog); analyze/format clean; arb valid; merge-tree dev clean, vs open PRs no NEW conflicts (6220/6283/6319 already conflict on dev); flash is per card (design.layout) like all entries
next: test/settings -j 1 branch vs base, ui_lint, write prbody/7968-qa
done: prbody/7968-qa 4c0bab6 (READY, 2026-12-21T20:20:47Z)
