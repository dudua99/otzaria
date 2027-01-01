claim: open0101 by worker 00-E at 2027-01-01T18:47:12Z
instructions: WORKER.md + notes/jan01.md section open0101 (table only, no push of code)
done so far: -
next: fetch upstream dev + the 29 open PRs, merge-tree each, check touched files vs #8606/#8611
progress 2027-01-01T18:51:12Z:
done so far:
- dev = 0f5df3b1c (one merge after 8bd2d6a126: #8621). All 29 PR heads fetched. git merge-tree vs dev: 27 clean; conflicts: #8428 (docs/design-system/CI_ENFORCEMENT.md), #8397 (test/navigation/small_screens/small_screens_bottom_bar_test.dart)
- no file deleted/renamed by #8606/#8611; same-file overlap list in progress (table1 in claim below when done)
next: flutter 3.50.4 analyze of dev + each PR merged on dev (worktree), then the table -> prbody/open0101-fix
progress 2027-01-01T19:03:05Z:
- #8397: merge conflict in small_screens_bottom_bar_test.dart (keep both); after merge 2 of its #8387 tests fail (finder NavigationBar -> MainNavigationBar of #8621, and 'ספרייה' no longer the selected label); PR head alone 4/4 pass
- #8428: conflict only in CI_ENFORCEMENT.md; right resolution = dev doc + baseline 483, UIL-020 100, UIL-029 64 (allows 47, Flutter 3.50.4 line from dev); catalog test 5/5
next: wait for /tmp/an/run.sh (analyze each merge), then write prbody/open0101-fix with TABLE.tsv
heartbeat: 2027-01-01T19:07:55Z (loop: flutter analyze of each PR merged on dev, /tmp/an/run.sh)
progress 2027-01-01T19:13:44Z:
- flutter analyze (3.50.4) of dev + each of the 27 clean merges: all "No issues found" (logs not kept; re-run: merge-tree + flutter analyze --no-pub)
- same-function proximity (blame ±12 lines around each PR hunk on dev): only #8733 sits next to #8606 code, and #8733 is based after #8606
next: running each PR's own changed test files (87 files) on its merge with dev (/tmp/an/tests.sh), then prbody/open0101-fix
heartbeat: 2027-01-01T19:22:57Z (loop: flutter analyze of each PR merged on dev, /tmp/an/run.sh)
done: prbody/open0101-fix c76f17e32 (2027-01-01T19:35:45Z)
