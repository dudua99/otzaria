claim fix-8045m
started: 2026-12-23T15:59Z
worker: 99-U1
instructions: WORKER.md + FIX.md + notes/8045m.md
wip: wip/fix-8045m (none yet)
done so far:
- Flutter 3.50.1 at /tmp/flutter, pub get ok on upstream/dev 4ba95a19d
- code read (tag 0.9.98.3+809): fixed-cost steps per run = requiresManualReindex, syncBookOrder (buildBookOrder over whole library + engine.setBookOrder), pendingStore read, buildWorkList (indexedFilePaths), loadSourceHashes, 3 cache warmUps, crash canary start, final commit, OPTIMIZE when books==null (wholeLibrary) or replacing; check scope -> StampChangeDetector over all indexed books
next: real-engine test: index N synthetic books then a 4-book run (wholeLibrary vs books list), per-stage ms (dev diagnostics)
heartbeat: 2026-12-23T16:03:07Z
