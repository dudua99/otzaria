claim: 2027-01-01T09:30:13Z worker 00-B
item: func46 refactor — the next long methods after func45
instructions: notes/jan01.md section split43 / func46 + func32 rules + prbody/func45-fix
wip: wip/fix-func46 (none yet)
next: read func32 rules and func45 TABLE.tsv, choose methods not touched by open PRs / split42 / func45
heartbeat: 2027-01-01T09:32:18Z
done so far:
- local base refactor/func46 = pr/8693 bcb90552c + merge refactor/func45 7b9492bf3 + merge refactor/split42 c7d073dfd (clean)
- analyzer length list (script len.dart), excluded files of 83 open PRs + base stack; candidates: _buildTocCacheForBook 229, buildSelectedTextCopy 200, buildDafPrintPdf 194, markShamorZachorProgress 162, _decodeWithLib 150, _searchTocHierarchically 146
next: read candidates, split 3-5 clearest, one commit each
heartbeat: 2027-01-01T09:35:39Z
- wip/fix-func46: 1965724f8 _buildTocCacheForBook 229->127; next commit buildDafPrintPdf 194->154 (_sheetPage)
next: markShamorZachorProgress (_sectionAt, _firstFreeColumn), then tests of the 3 files branch vs base (base = c64795f63), analyze whole project, ui_lint, merge-tree, TABLE/BODY/VERDICT
heartbeat: 2027-01-01T09:37:23Z
- wip/fix-func46 @ 538ea9efe: 3 commits (seforim_repository _buildTocCacheForBook, daf_print buildDafPrintPdf, reader_shamor_zachor markShamorZachorProgress)
- ui_lint --check 0 new; merge with dev clean; no open PR touches the 3 files; baseline.json unchanged
running: related tests 130 entries (/tmp/claude-0/s/rel46t.txt) branch vs base worktree ../base46 (c64795f63), flutter test -j 2
next: counts, flutter analyze whole project, push refactor/func46, TABLE/BODY/VERDICT
done: prbody/func46-fix c095a966e (branch refactor/func46 @ 538ea9efe) 2027-01-01T09:47:57Z
