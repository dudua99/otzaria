claim: 2026-12-28T15:55:09Z worker 00-W1
item: re8299 (PR #8299 moved to the new library panel after #8306)
instructions: FIX.md + notes/new28.md (After the merge of #8306, re8299)
wip: wip/fix-re8299 (none yet)

heartbeat: 2026-12-28T16:03:57Z
wip: wip/fix-re8299 924d221ca
done so far:
- failing test b609bf2ca (test/library/view/library_search_results_test.dart, 2 tests #8277) fails on dev 6e2933a3e: ['ספר הפלאה','פלאי הכנסת','פלא יועץ']
- fix in library_result_filters.dart displayedLibraryResults + helper from PR #8299 in data_repository.dart; file passes 13/13
next: full test/library + test/data/repository on branch and dev, merge-tree, real shots, prbody
heartbeat: 2026-12-28T16:26:02Z (loop, building linux app for real shots)

done: prbody/re8299-fix 219daeb72 (READY; wip/re-8299 @ 924d221ca; shots qa-shots/8277-real2 @ 2ba560565) 2026-12-28T16:29:10Z
