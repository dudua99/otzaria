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
