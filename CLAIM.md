claim: fix-r24-dead
by: worker 99-U10
started: 2026-12-24T06:04:11Z
instructions: QA.md + notes/round24.md + notes/r24-dead.md + FIX.md
next: read notes, scout dead code
wip: wip/fix-r24-dead (none yet)
heartbeat 2026-12-24T06:11:44Z: scan done (regex name count over lib/, then git log -S per name). candidates: LibraryProviderManager.getBookDataSource+sourceIndicator (dead 516ed85a8), extractReferenceWordsFromLine (0d325e332), noteWithinDateRange (4dbbd481c), scheduleAfterTwoFrames (079d6274b), restoreCommentaryLineBreaks (8e37420cb), linkContentFromDbLines (edeb8b140), isReleasedBy (f7aafb62b), userCommentatorTitles+loadUserCommentatorTitles (71284528c), reorderedBuiltInToolIds (80a85bd7e), gateway.getFacetCounts chain (2e94667b6), truncateBookCardDescription (b1254207b)
next: one commit per topic on refactor/dead-code-r24-dead from upstream/dev 136465554
heartbeat 2026-12-24T06:19:45Z: wip/fix-r24-dead bce891373 — 8 topic commits done (getBookDataSource+sourceIndicator, extractReferenceWordsFromLine, noteWithinDateRange, scheduleAfterTwoFrames, restoreCommentaryLineBreaks, isReleasedBy, userCommentatorTitles x2, reorderedBuiltInToolIds). Skipped (uncertain): decodePatchToFile (palmoni5 kept 'historical void API'), linkContentFromDbLines (worker parity reference), test hooks over live private code.
next: getFacetCounts chain, truncateBookCardDescription (grid_items #8046 check); then analyze, related suites branch+base, merge-tree vs open PRs, prbody
heartbeat 2026-12-24T06:23:25Z: wip bce891373 final 8 topics (lib -180 net). merge-tree vs 40 open PRs: no new conflict. running related suites on branch (/tmp/sc/run.sh; files list = changed tests + test/data_providers test/personal_notes test/book_common/selection test/plugins/services test/user_content_import test/tools), then base worktree ../base. next: analyze, compare, prbody/r24-dead-fix
heartbeat 2026-12-24T06:39:55Z: final branch refactor/dead-code-r24-dead @ 62dde94b0 pushed; branch suite 7133 pass/36 skip/2 fail (root env); base suite running in /home/user/base. next: compare, push prbody/r24-dead-fix
done: prbody/r24-dead-fix d2dfb3b (branch refactor/dead-code-r24-dead @ 62dde94b0) 2026-12-24T06:46:22Z
