claim fix-8277
time: 2026-12-26T20:52:58Z
worker: 00-F
instructions: FIX.md + notes/in/8277.md
done so far:
- root cause found: the 'ספר הפלאה' results are 25 OFFICIAL FOLDERS (Rambam Sefer Hafla'ah under Mishneh Torah commentators) in seforim.db v41; library_browser.dart shows every official folder before books since 80a35c9eb (#2691), even when the query is only inside a word.
- plan: official folder leads only if each query word starts a word in its title; else goes with other folders after books.
- failing widget test written in test/library/view/library_search_results_grid_test.dart (group #2691)
heartbeat: 2026-12-26T21:00:37Z
next: run failing test, commit to wip/fix-8277, implement fix in _displayedSearchCategories
heartbeat: 2026-12-26T21:18:37Z (loop, running test/library+test/data/repository branch then base)
done: prbody/8277-fix 90d171315a9e (branch fix/library-search-whole-word-8277 @ b079a6538) 2026-12-26T21:19:20Z
heartbeat: 2026-12-26T21:33:39Z (loop, running test/library+test/data/repository branch then base)
