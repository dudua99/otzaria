READY
branch: refactor/dead-code-r24-dead @ 62dde94b0 (base upstream/dev 136465554), 8 commits, one per topic — each can be dropped alone
PR title: הסרת קוד מת: שמונה פונקציות שנשארו בלי קוראים (getBookDataSource, sourceIndicator, ועוד)
lib: 12 files, +0 −180 net (−601 lines overall with tests/fakes; +33 test lines that redirect checks to the live paths)

## Method
1. Every public name declared in lib/ (regex over 1,862 files) counted as a whole word across lib/; names that occur once (= only their declaration) → 284.
2. Dropped overrides, `*ForTesting`/`debug*` hooks and thin wrappers over live private code (a test entry to live logic is not dead).
3. For each of the rest: `git log -S/-G` to the commit that removed the last caller; checked docs/, tool/, integration_test/, packages/ (no use), the open-PR hunks (notes/perf-avoid-files.md), and whether the removing commit kept it on purpose.

## Removed (certain proof; last use removed in)
| # | item | created | last caller removed | lib lines |
|---|---|---|---|---|
| 1 | LibraryProviderManager.getBookDataSource + LibraryProvider.sourceIndicator (+2 impls, +40 test fakes) | 3e2e0ab1d R 2025-11-21 | 516ed85a8 DeveShlomo 2026-04-30 ("מחיקת אייקון 'DB' — זה היה רק נסיוני"); wrapper removed 779410fdb #2617 | −37 |
| 2 | extractReferenceWordsFromLine + kReferenceWordsLimit + wordPattern | 2a82cd9a0 Y-Ploni 2025-11-04 | 0d325e332 gaon-gadol 2025-12-08 (its only caller removed in 159651658 #2347) | −31 |
| 3 | noteWithinDateRange | 37ed564ba palmoni5 2026-05-27 | 4dbbd481c ypl 2026-11-30 (#6426: filter moved to SQL) | −11 |
| 4 | scheduleAfterTwoFrames (+ test file, + test_timings line) | 5c83a5717 palmoni5 2026-05-25 | 079d6274b palmoni5 2026-06-07 (#413) | −17 |
| 5 | restoreCommentaryLineBreaks | 95b686c19 abaye 2026-10-05 | 8e37420cb ypl 2026-12-06 (→ restoreCommentarySelection) | −23 |
| 6 | PluginRuntimeDispatcher.isReleasedBy | 7074f8b67 palmoni5 2026-10-21 (#3018) | f7aafb62b ypl 2026-11-06 (#4149) | −12 |
| 7 | UserContentRepository.userCommentatorTitles + loadUserCommentatorTitles (wrappers: `.keys.toList()`) | c4ee9ca4c palmoni5 2026-07-03 | 71284528c ypl 2026-12-06 (#6726) | −31 |
| 8 | reorderedBuiltInToolIds | ec6a6bcdb נתנאל_26 2026-08-06 | 80a85bd7e נתנאל_26 2026-12-03 (groups for built-in tools) | −19 |

## Looked at, NOT removed (uncertain — list for the maintainers)
- SearchEngineGateway.getFacetCounts + the 4 getFacetCounts* members of SearchEngineOperations (~70 lib lines): last caller removed in 2e94667b6 (#2617, merged 16.10 09:07), but Y-PLONI added the `/…/` regex branch to it the same day (75cf1a50c, 13:50) → may be kept on purpose. Maintainer decision.
- decodePatchToFile (17 lines, no caller, no test): palmoni5 kept it on purpose in e2ec6c062 ("retaining the historical void API").
- truncateBookCardDescription + kBookCardDescriptionMaxCharacters: the card description is hidden "זמני" (d568ce3b1); mmichaelush restored it (9a8a4a486) and the owner reverted it (ed679033d) — may come back; grid_items.dart is also in #8046.
- linkContentFromDbLines: used as the reference of the worker-vs-direct parity test in db_read_worker_test; file in #7939's area.
- withCommentatorVisibility (never called since 26b894a3e, ypl): a test helper for the bridge fake; would need rewriting the bridge test.
- Test entries to live private code (filterToolEntries, readAttachedAcronyms, pinnedToolIdsForNavRail, evaluateCandidate, extractPathFromTocEntries, mergeGoogleEventPages, restoreSelectedTextLineBreaks, takeRequestedTab, unpersistedTabIds, getParentCategory, checkLibraryPending …): not dead.
- changeCalendarNotificationTime (4 lines): dead since ad8fe3e8c, too small to be worth a commit.

## Checks
- flutter analyze (whole project): No issues found.
- merge-tree against the 40 open PRs of notes/perf-avoid-files.md: no new conflict (3036/6220/6283/6319 conflict on dev already, same file sets, none of ours).
- Suites: see BODY.md "## בדיקות".
  - branch (bce891373 = 62dde94b0 minus 3 import blank lines that the local formatter had added and were dropped before the final push): 7,133 pass / 36 skip / 2 fail
  - base upstream/dev 136465554: 7,154 pass / 36 skip / 2 fail; same 2 failures (root-only env: unreadable file readable to root); difference 21 = removed tests (4+5+1+3+1+7)
- Reproduce: list = changed test files + test/data_providers test/personal_notes test/book_common/selection test/plugins/services test/user_content_import test/tools; `flutter test -j 4 <list>` on both trees (needs libgtk-3-dev for the native-assets build).
- Note: local `dart format` (3.50.1) wanted to add blank lines between import groups in files dev keeps without them; those 3 hunks were reverted so the diff has no formatting-only change.
