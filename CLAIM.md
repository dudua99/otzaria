claim: fix-idxmem8521
started: 2026-12-30T11:11:14Z
worker: 99-U7
instructions: FIX.md + notes/pal30.md rules + section idxmem8521
plan: measure indexing memory on dev (engine version, writer heap, merge threads, resource sampler); fix only with measured peak reduction
wip: wip/fix-idxmem8521 (none yet)
next: read indexing pipeline code on upstream/dev
heartbeat: 2026-12-30T11:24:26Z
wip: wip/fix-idxmem8521 e039063e73
done so far:
- dev bcaafd11b uses otzaria_search a4748615 (SeforimSearchEngine v0.3.5); 0.9.98.3 used otzaria_search_engine 7.0.1 (pub.dev, other engine)
- app build path: LibraryIndexJob -> updateChangedBooks() with default threads=2, writer heap 64 MB, then background full merge (repack) with merge_thread_*
- economy (IndexingResourcePolicy) only lowers thread priority + rests; no memory knob passed
- harness test/idxmem (runHere on real v44 seforim.db, system libzstd) + tool/idxmem/sample.sh; 4 cores/15 GB container
next: finish normal run (/opt/run/r0.log, s0.txt), then economy run, then merge-phase peak analysis
