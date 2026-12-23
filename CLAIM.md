claim: fix-7050h
by: worker 99-U1, started 2026-12-23T06:47Z, updated 2026-12-23T06:55:31Z
what: #7050 library shakes at startup because of the HebrewBooks folder (deferHebrewBooks second phase)
instructions: FIX.md + notes/7050h.md
wip: wip/fix-7050h ea55de908
done so far:
- test 706a15581 test/library/view/library_hebrewbooks_second_phase_test.dart: grid FAILS on dev 5d9aabf7e (ScrollableState recreated), list passes
- root cause: 8bd12d9cb two-phase load + mergeHebrewBooksIntoLibrary copies categories; grid key PageStorageKey(category) (89e449aca) object identity
- fix ea55de908: key by category.path (grid, search grid, CategoryPreviewPanel); test passes
next: related suites test/library -j 1 branch vs base, analyze, ui_lint, merge-tree, BODY/VERDICT (shots: no visual change in look; maybe frame proof)
done: prbody/7050h-fix b232523 (branch fix/library-hebrewbooks-second-phase-7050 @ ea55de908) 2026-12-23T07:17:28Z
