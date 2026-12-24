claim: fix-r24-dead
by: worker 99-U10
started: 2026-12-24T06:04:11Z
instructions: QA.md + notes/round24.md + notes/r24-dead.md + FIX.md
next: read notes, scout dead code
wip: wip/fix-r24-dead (none yet)
heartbeat 2026-12-24T06:11:44Z: scan done (regex name count over lib/, then git log -S per name). candidates: LibraryProviderManager.getBookDataSource+sourceIndicator (dead 516ed85a8), extractReferenceWordsFromLine (0d325e332), noteWithinDateRange (4dbbd481c), scheduleAfterTwoFrames (079d6274b), restoreCommentaryLineBreaks (8e37420cb), linkContentFromDbLines (edeb8b140), isReleasedBy (f7aafb62b), userCommentatorTitles+loadUserCommentatorTitles (71284528c), reorderedBuiltInToolIds (80a85bd7e), gateway.getFacetCounts chain (2e94667b6), truncateBookCardDescription (b1254207b)
next: one commit per topic on refactor/dead-code-r24-dead from upstream/dev 136465554
