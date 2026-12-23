claim fix-8045m
started: 2026-12-23T15:59Z
worker: 99-U1
instructions: WORKER.md + FIX.md + notes/8045m.md
wip: wip/fix-8045m fbf315953 (test/indexing/small_run_cost_8045m_test.dart; run: SIZES=2000,8000 flutter test <file>)
done so far:
- Flutter 3.50.1 at /tmp/flutter, pub get ok on upstream/dev 4ba95a19d
- code read (tag 0.9.98.3+809): fixed-cost steps per run = requiresManualReindex, syncBookOrder (buildBookOrder over whole library + engine.setBookOrder), pendingStore read, buildWorkList (indexedFilePaths), loadSourceHashes, 3 cache warmUps, crash canary start, final commit, OPTIMIZE when books==null (wholeLibrary) or replacing; check scope -> StampChangeDetector over all indexed books
- dev real engine: +4 books after 8000 books (361MB index) = ~100ms total, all stages flat (wholeLibrary and books-only); check=library scan with text reads 2.5ms/book synthetic; huge book 20000 lines ~1s
- engine optimize on both 7.0.1 and 7.6.2 only merges when >8 segments / >30% deletes
next (was: real-engine test: index N synthetic books then a 4-book run (wholeLibrary vs books list), per-stage ms (dev diagnostics)) -> same on tag in worktree /tmp/tagwt with Flutter 3.47.7; engine reopen time
heartbeat: 2026-12-23T16:03:07Z
heartbeat: 2026-12-23T16:12:50Z
done: prbody/8045m-fix 3f5e9c4 (NOT READY / NEEDS REPORT; experiments wip/fix-8045m 0aa9d4a79)
finished: 2026-12-23T16:20:58Z
