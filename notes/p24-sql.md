# p24-sql — queries of the library DB (rules: notes/round24.md)
Area: lib/data/data_providers/** (database_library_provider.dart 6,578 lines, db_read_worker), lib/data/repository/seforim_repository.dart (3,874), lib/migration/** DAOs. Use the real DB v44.
1. collect every SQL text that the app sends in the common actions (open a book, commentary panel, links panel, TOC, library tree, book info, find-ref candidates); EXPLAIN QUERY PLAN for each; list full scans of big tables (line, link, tocEntry), temp B-trees, and functions that disable an index.
2. N+1: loops that send a statement per row/per commentator/per line where one statement would do; the same statement with the same arguments sent twice in one action.
3. columns read but never used (big text/blob columns), rows read and then filtered in Dart.
A needed new index belongs to Otzaria/SeforimLibrary, not here: only report it with numbers (size of the DB, build time), don't implement. Results must be identical, ordering included: compare over ≥200 real books.
