claim qa-split36
worker: 00-G, started 2027-01-01T01:05Z
instructions: QA.md + notes/round29.md split29 rules + notes/dec31.md (split31d, split32, split* rows)
wip: none (QA, no code change so far)
done so far:
- split_check b9993cfda..719ef2d52: MISSING 0, ADDED code 0, names 12->12
- own check: extension bodies - no instance member shadowed by a top-level/import name; moved statics (_nonWord, _phraseQuotes, _resultSpanKey) moved with their users
- flutter analyze whole project clean, dart format clean, ui_lint 0 new, baseline.json unchanged
- refs: isWholeLibrarySelection 3/3, searchScopeSummary 5/5, SearchScopeMenuLayout 5/5, SearchResultTile 26/26
running: full flutter test, branch in /home/user/otzaria (qa @ 719ef2d52), dev in /home/user/devbase (b9993cfda); logs /home/user/s36qa/*.log
next: compare full-suite failures, merge-tree vs open PRs + current dev, Xvfb start, BODY/VERDICT -> prbody/split36-qa
heartbeat: 2027-01-01T01:20:46Z (loop)
done: prbody/split36-qa bba7e4245 (READY, no new commits; branch refactor/split36 @ 719ef2d52e) 2027-01-01T01:31:56Z
