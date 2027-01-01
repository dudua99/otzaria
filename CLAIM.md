claim fix-func42
worker 00-D
started: 2027-01-01T05:38:16Z
instructions: notes/jan01.md func42 + notes/dec31.md func32 + FIX.md
wip: wip/fix-func42 (none yet)
next: read rules, pick methods
progress 2027-01-01T05:42:52Z: base refactor/round-0101 @ d0074bfd3; method lengths via analyzer (scratch script). Excluded: files of 71 open PRs (refs/pull/*/merge, minus 5 stale Aug-2026-base PRs), our unmerged refactor/perf branches <10d, round-0101, func41, split39 files (unclean_exit_detector, legacy_word_*, about_settings_tab), func32-41 TABLEs.
candidates: DeclarativeProgramCompiler.compile(138)/_validateCommandArgs(137), SemanticCatalogProfile.parse(139), ZipExtractorService.checkAndExtractZipIfNeeded(124)
next: read and split, one commit per method, push wip/fix-func42
progress 2027-01-01T05:45:20Z: wip: wip/fix-func42 e65c3d60a6 — 4 commits on round-0101: compile 138->?, _validateCommandArgs, SemanticCatalogProfile.parse, ZipExtractorService.checkAndExtractZipIfNeeded (analyze clean per file)
next: split_check vs round-0101, method lengths table, related tests branch vs base, full analyze, ui_lint, merge-tree vs open PRs, prbody
progress 2027-01-01T05:49:15Z: split_check MISSING 12 (all call heads / local fn renamed), names 8->8; lengths compile 138->54, _validateCommandArgs 137->84, parse 139->71, checkAndExtract 124->76; analyze only the dev error (DafBookLayout.pairs); format clean; ui_lint 0 new; merge-tree 0 new conflicts vs 71 open PRs.
running: flutter test -j 3 on test/plugins test/semantic_search + 7 files (branch then base worktree /tmp/base); re-run: same command in each
next: compare counts, write prbody/func42-fix (BODY, VERDICT, TABLE.tsv, SPLIT_CHECK.txt)
done: 2027-01-01T06:10:25Z prbody/func42-fix 558abdc (READY, branch refactor/func42 @ e65c3d60a6)
