claim: qa-load-library2
time: 2026-12-27T07:23:30Z
worker: 00-B
instructions: QA.md + prbody/load-library2-fix VERDICT
next: read VERDICT, setup env
heartbeat: 2026-12-27T07:28:06Z
done so far:
- branch perf/user-books-on-miss-load-library2 @ 7cfd21a78 checked out; diff read: per-candidate semantics, order, legacy fallback, attached and throwIfUnavailable equal to dev
- SUSPECT: dev opened user_books.db (UserBooksDatabaseHolder.repository -> openDbPath + configureSearchLineSource) on every official book open as a side effect; loadUserLinksForBook / userCommentatorTitles (user_links_loader.dart:30/143/165) return [] while openDbPath==null. On the branch only the background prune in LibraryBloc load opens it -> race at startup for a restored tab?
next: test proving openDbPath/user links after official open dev vs branch; check startup order (restored tab vs prune)
done: prbody/load-library2-qa 1e71bb7 (NOT READY: user links missing in restored official tab; wip/qa-load-library2 65ec0f0)
