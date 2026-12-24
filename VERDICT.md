READY
branch perf/commentators-by-book-p24-sql @ fe88a47495 (base upstream/dev 136465554d): 9dfc3336b6 test (fails on dev) + fe88a47495 fix. Plain push to origin as wip/fix-p24-sql; the coordinator pushes the branch name it wants. PR title: "ביצוע: רשימת המפרשים בפתיחת ספר קוראת את קישורי הספר בלבד (פי 150)"

Change: lib/migration/database/sql/LinkQueries.sq, selectCommentatorsByBook: `JOIN connection_type ct` → `CROSS JOIN connection_type ct` inside the counting subquery (+1 comment line). Net lib/: +1 line (a comment), 0 Dart lines.
Root cause: library v44 (SeforimLibrary v44-20261218123905) has sqlite_stat1 rows for every link index EXCEPT idx_link_type (link: idx_link_source_book "7149097 904", idx_link_type_* … ; idx_link_type: none). Without a stat row SQLite assumes the index is selective, drives from connection_type → idx_link_type and walks ALL commentary-type links in the library, then filters sourceBookId. CROSS JOIN fixes the join order: idx_link_source_book (sourceBookId=?) first. Same technique the DAO already uses for the official line-range queries (link_dao.dart _lineRangeQuery).
User action: opening any text book (TextBookBloc._loadCommentatorsInBackground → getCommentatorsDetailed → worker 'commentatorsByBook' → LinkDao.selectCommentatorsByBook). It runs on the DB worker, so the time is latency until the commentators list / default commentators are available, and it occupies the worker (other reads queue behind it).

Numbers (app's own SQLite via flutter test, MyDatabase.withPath(v44, readOnly: true, official: true) — the worker's mode —, LinkDao.selectCommentatorsByBook, median of 5 per book):
| | dev | branch |
|---|---|---|
| 210 books (5 biggest + every ~40th id) — sum of medians | 71,104 ms | 479 ms |
| per book, typical | ~340 ms | ~0–3 ms |
| בראשית (id 1, 124,981 links) | 369 ms | 85 ms |
| ברכות (103) | 351 ms | 29 ms |
| שבת (104) | 354 ms | 38 ms |
| משנה תורה, הלכות שבת (308) | 347 ms | 10 ms |
| שולחן ערוך, אורח חיים (382, most links in the library: 142,239) | 389 ms | 98 ms |
| slowest ratio branch/dev over the 210 | | 0.25 (no book slower) |
| statements per call | 2 | 2 (unchanged) |
Results: JSON of the returned rows (order included) byte-identical for all 210 books. Python sqlite3 (another SQLite build) shows the same plans and 205/205 identical results.

All candidates looked at:
| candidate | measured | decision |
|---|---|---|
| selectCommentatorsByBook plan (above) | 340 ms → ~2 ms per book open | ACCEPTED |
| EXPLAIN QUERY PLAN of every named query in lib/migration/database/sql/*.sq on v44 | no full scan of line/link/tocEntry; only temp B-trees on small result sets (GROUP BY/ORDER BY of ≤ few hundred rows), selectAll of book/category (whole-table by design) | nothing to do |
| statements per action (db.trace, worker mode, 200 books): getBook 5 (book + authors/topics/pubPlaces/pubDates), getBookToc 1, getLines 1 (+3 once per connection for the zstd dict), getAvailableCommentators 1, getLineBreadcrumb 1; 0 duplicate statements | lean | REJECTED (nothing to remove) |
| getBooksByCategory = 1 + 4N statements (relations per book) | N+1 | REJECTED: reached only by deleting personal-book categories (off_ui_deletion, just to test emptiness) and BookLocator's category fallback when categoryId is null — not a common user action |
| commentary link contents (getLinkContentLines) | already batched through DbReadWorker.batched('linkContent') | nothing to do |
| the same statement in non-official mode re-reads `PRAGMA schema_version` 5× per getBook | only when not opened official+readOnly (user/attached DBs) | REJECTED: not the official path |
Library side (report only, not implemented, belongs to Otzaria/SeforimLibrary): run ANALYZE after creating idx_link_type (or create it before ANALYZE) — the missing sqlite_stat1 row is what misleads the planner; any other query that joins connection_type before link can hit the same plan. Size/build-time not measured.

Tests: test/migration/commentators_for_reference_test.dart (+1 test: v44 sqlite_stat1 rows copied into the fixture, the SQL that LinkDao actually runs is captured with db.trace and must SEARCH l USING idx_link_source_book) — fails on dev ("SEARCH l USING INDEX idx_link_type (connectionTypeId=?)"), file 19/19 on the branch. flutter test -j 4 test/migration test/data_providers test/text_book/available_commentators_user_book_test.dart: +1010 ~4 -3; the 3 failures (wal_fallback_connection_test "מסד מצב משתמש קיים ומוגן כתיבה", file_sync_document_formats_test "כשל קריאה זמני", file_sync_scan_failures_test "כשל קריאה (הרשאות)") fail identically on dev here: they rely on file permissions and this container runs as root. dart format: no change; flutter analyze on the test file: no issues. No Dart file in lib/ changed (ui_lint not applicable). Open-PR overlap: LinkQueries.sq and the test file are not in notes/perf-avoid-files.md.

Reproduce: download v44 seforim-schema7.db.zst.part-000/001, zstd -d → seforim.db; `ln -s $(ldconfig -p | awk '$1=="libzstd.so.1"{print $NF;exit}') /tmp/z/libzstandard_linux_plugin.so`; put the harness in BODY.md "מדידה" as test/tmp_cbb_test.dart; `LD_LIBRARY_PATH=/tmp/z SQLT_DB=…/seforim.db SQLT_OUT=out.txt flutter test test/tmp_cbb_test.dart` on dev and on the branch; compare column 3 (row JSON) and the TOTAL line.
