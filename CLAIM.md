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
heartbeat: 2026-12-30T11:46:27Z
- normal run: 448 s, maxAnon 922 MB, maxFile(mmap) 2437 MB, VmHWM 3.36 GB (peak in the repack merge, 4 merge_thread_*)
- economy run: 781 s, maxAnon 960 MB, same file peak -> economy = CPU only, no memory effect
- old engine 7.0.1 (0.9.98.3): DEFAULT_WRITER_HEAP_SIZE 300 MB desktop + 4 book workers x 96 MB buffers; dev: 64 MB heap, 2 threads
next: 2-core run (/opt/run/r2.log), then fake-sampler test + BODY/VERDICT (likely ALREADY FIXED by #8213 engine switch)
done: prbody/idxmem8521-fix 696cecb (2026-12-30T11:55:55Z)
