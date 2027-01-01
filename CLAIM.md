claim: open0101 by worker 00-E at 2027-01-01T18:47:12Z
instructions: WORKER.md + notes/jan01.md section open0101 (table only, no push of code)
done so far: -
next: fetch upstream dev + the 29 open PRs, merge-tree each, check touched files vs #8606/#8611
progress 2027-01-01T18:51:12Z:
done so far:
- dev = 0f5df3b1c (one merge after 8bd2d6a126: #8621). All 29 PR heads fetched. git merge-tree vs dev: 27 clean; conflicts: #8428 (docs/design-system/CI_ENFORCEMENT.md), #8397 (test/navigation/small_screens/small_screens_bottom_bar_test.dart)
- no file deleted/renamed by #8606/#8611; same-file overlap list in progress (table1 in claim below when done)
next: flutter 3.50.4 analyze of dev + each PR merged on dev (worktree), then the table -> prbody/open0101-fix
