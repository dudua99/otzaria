claim: fix-hang-db by worker U1 (started 2026-12-29T16:13Z)
instructions: WORKER.md + FIX.md + notes/hang29.md section hang-db + notes/in/8402.md 8389.md
wip: wip/fix-hang-db 8aa3e0ef3 (test 850f9cb31 + fix)
done so far:
- #8402: reporter build 1b9f23664 (26.10) has the UI-isolate fallback; dev 2424788624 (3.11) moved the worker-unavailable fallback to an isolate -> covered by dev for official books
- still on UI isolate in dev: attached-library books, _selectCommentatorsByBook -> repository.database.linkDao.selectCommentatorsByBook (text_book_repository.dart ~894); v44: up to 142,239 link rows scanned for one book (שו"ע או"ח), 54ms warm here
- #8389: user books: SqliteDataProvider._lineTexts -> repository.getLines on UI for non-official (sqlite_data_provider.dart:705)
heartbeat: 2026-12-29T16:15:34Z
next: failing test (temp-table shadow on the attached UI connection, like 2424788624) + isolate fix for attached; then #8389 measurement; #7517 listByKind
- #8402 fix done on wip: attached commentators-by-book in Isolate.run (MyDatabase.untrusted), test shadows link on the UI connection (fails dev, passes)
- #8389 measured: synthetic user DB 3,199 books + 2,918-line book (8.7M chars): getLines whole book 80ms on UI, window 10-16ms -> reads do not explain 50s/10s; no speculative fix
- #7517 listByKind: already off UI in dev 4784fe93bc (16.12)
next: related tests branch vs dev, analyze/format/ui_lint, merge-tree open PRs, prbody/hang-db-fix
done: prbody/hang-db-fix e4f2796f2f5b0a8024a18a4babb8666a75293185 (branch fix/attached-commentators-off-ui-8402 @ 82019f0a5)
