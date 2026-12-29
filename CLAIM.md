claim: fix-hang-db by worker U1 (started 2026-12-29T16:13Z)
instructions: WORKER.md + FIX.md + notes/hang29.md section hang-db + notes/in/8402.md 8389.md
wip: wip/fix-hang-db (not yet)
done so far:
- #8402: reporter build 1b9f23664 (26.10) has the UI-isolate fallback; dev 2424788624 (3.11) moved the worker-unavailable fallback to an isolate -> covered by dev for official books
- still on UI isolate in dev: attached-library books, _selectCommentatorsByBook -> repository.database.linkDao.selectCommentatorsByBook (text_book_repository.dart ~894); v44: up to 142,239 link rows scanned for one book (שו"ע או"ח), 54ms warm here
- #8389: user books: SqliteDataProvider._lineTexts -> repository.getLines on UI for non-official (sqlite_data_provider.dart:705)
heartbeat: 2026-12-29T16:11:33Z
next: failing test (temp-table shadow on the attached UI connection, like 2424788624) + isolate fix for attached; then #8389 measurement; #7517 listByKind
