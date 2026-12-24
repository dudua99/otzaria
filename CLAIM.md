claim: fix-p24-sql
time: 2026-12-24T05:16:39Z
worker: 99-U1 (session 01P7)
instructions: WORKER.md + notes/round24.md + notes/p24-sql.md
wip: wip/fix-p24-sql (none yet)
done so far:
- claimed
next: read notes, measure find-ref typing with real v44 DB
progress 2026-12-24T05:19:20Z: v44 DB at /tmp/w/db (SeforimLibrary v44-20261218123905 part-000+001); temp harness test/tmp_sqltrace_test.dart (sqlite3 3.9.3 db.trace, MyDatabase.withPath(readOnly,official)+SeforimRepository, LD_LIBRARY_PATH symlink libzstandard_linux_plugin.so->libzstd.so.1). Single-book reads lean: getBook 5 stmts, getBookToc 1, getLines 1, getAvailableCommentators 1. .sq EXPLAIN: no full scans of line/link/tocEntry.
next: getBooksByCategory 1+4N (db_read_worker byCategory includeRelations; book_locator category path) - measure + who calls it
progress 2026-12-24T05:30:58Z: WIN found + implemented. wip: wip/fix-p24-sql fe88a47495 (9dfc3336b6 test fails on dev, fe88a47495 fix: LinkQueries.sq selectCommentatorsByBook JOIN->CROSS JOIN connection_type). Root: v44 has no sqlite_stat1 row for idx_link_type -> planner scans all commentary links. App SQLite (harness test/tmp_cbb_test.dart, not committed): 210 books 71.1s -> 0.48s summed medians, results JSON identical; worst book 382 389->98ms.
running: flutter test -j 4 test/migration test/data_providers (log /tmp/w/suite.log)
next: suite result, ui_lint/analyze, merge-tree vs open PRs, write prbody/p24-sql-fix
done: prbody/p24-sql-fix 2a9087ffc1d766c9798347b955a0928df534ab12 (2026-12-24T05:36:16Z); branch wip/fix-p24-sql fe88a47495
