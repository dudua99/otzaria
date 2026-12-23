claim fix-7876b
2026-12-23T15:07:52Z worker 99-U8: investigate per FIX.md + notes/7876b.md -> prbody/7876b-fix
instructions: FIX.md + notes/7876b.md + notes/in/7876.md
wip: wip/fix-7876b (none yet)
next: read delta apply code at tag 0.9.98 vs dev, linksRange fallback caching
2026-12-23T15:11:21Z progress:
- build 463030539460 is not in upstream; the stack lines (sqlite_data_provider.dart:259, library_update_repository.dart:1068/418) match tag 0.9.98.3+809 (f6921637a) exactly.
- 0.9.98.3: closeForExternalWrite throws plain StateError when FindRef not released; finally of _applyStepInQueue catches only DbReadWorkerNotReleased -> step throws after COMMIT -> result not recorded -> no refreshAfterDbUpdate, no deferred verify, BLoC: error, hasUpdate=false, changedBookIds empty (no reindex).
- dev (4ba95a19d): same pattern, throws LibraryDbNotReleased (not caught in finally either).
- linksRange fallback at 0.9.98.3/dev = temp isolate query (NOT empty list) -> note point 4 suspicion does not hold as stated.
- downloading v42 db parts + patch-v42-v44 (64MB) + v44 to /home/user/data (asset names seforim-schema7.db.zst.part-000/001)
next: apply patch-v42-v44 to v42 with 0.9.98.3 PatchApplier, simulate WAL-left state, compare link tables vs v44
2026-12-23T15:21:39Z heartbeat: running repro (0.9.98.3 worktree /home/user/old, test/zz/repro_test.dart, local harness): v42 + patch-v42-v44 in WAL, cleanup skipped, probe links. probe of 0.9.98.3 code on clean v42 vs v44 (68 books): no drop.
2026-12-23T15:25:03Z findings (verified):
- 0.9.98.3 code (worktree of f6921637a, Flutter 3.47.7) reading clean v42 vs v44, 68 books (12 named + 56 random with links), lines 0-400: v42 100186 links, v44 101321, no book dropped >30%.
- repro of the reporter's order (real PatchApplier 05d6585, flags as 0.9.98.3, v42 copy, WAL, FindRef-like reader open, leave-WAL skipped): normalize fails 'database is locked', WAL 1.65GB stays in session; links: same session 101321 / after restart 101321 = identical per book to clean v44; link/link_anchor/link_range/link_coverage/book_has_links/connection_type counts = v44; deferred tables [connection_type, generation, zstd_dict, default_targum] equal v44.
- => the failed cleanup does NOT lose links (DB content = v44). Still a dev bug: LibraryDbNotReleased in leave-WAL after COMMIT makes the step throw -> no refresh, no deferred verify, BLoC error + hasUpdate=false/changedBookIds empty (changed books not reindexed).
next: decide fix of the dev bug (test first) vs NOT READY; write BODY/VERDICT
2026-12-23T15:31:41Z wip: wip/fix-7876b a159628a6 (test 28debbd3c fails on dev, fix a159628a6 passes)
next: related suites branch vs base (/home/user/base), ui_lint, merge-tree vs open PRs, BODY/VERDICT
2026-12-23T15:40:42Z heartbeat: branch suite done (test/library_update test/find_ref db_read_worker_test: see branch counts); base suite running: /home/user/runsuite.sh /home/user/base /home/user/base.log
2026-12-23T15:52:38Z done: prbody/7876b-fix 7e3e044 (READY, Refs #7876; branch fix/leave-wal-findref-not-released-7876 @ a159628a6)
