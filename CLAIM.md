claim qa-noteline0101 2027-01-01T05:38:35Z worker 00-A
instructions: WORKER.md + QA.md + notes/jan01.md section noteline0101
next: read prbody/noteline0101-fix, worktrees
progress 2027-01-01T05:41:20Z: diff read (while loop skips occurrences inside the first line). Differential probe 28 cases dev vs branch: only in-line occurrences change (2-3 -> single line), real multi-line selections unchanged (2-3, 2-4, 3-4 whole). Extra: word twice in one line without occurrenceIndex was a 2-line note on dev, single line on branch.
running: related tests (test/personal_notes + importers + daf_selection_actions_test) on /home/user/wn (branch) then /home/user/wd (dev), logs /tmp/nt_b.log /tmp/nt_d.log
next: compare, analyze/format/ui_lint, merge-tree vs open PRs (#3036 #8337), prbody/noteline0101-qa
done: prbody/noteline0101-qa 01a149f80 (2027-01-01T05:47:30Z) READY, no new commits
