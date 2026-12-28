claim fix-8367
started: 2026-12-28T08:05:28Z
worker: 00-W3
will: fix #8367 per FIX.md + notes/new28.md section 8367
instructions: FIX.md + notes/new28.md (8367)
wip: wip/fix-8367 (none yet)
next: read notes, reproduce
heartbeat: 2026-12-28T08:07:45Z
done so far:
- read issue #8367 (triage: index 27.5→31.2GB, economy, libraryJob build, merging 0/0, free 8.5GB); v44 prebuilt index is ~2.8GB on disk
- app code read: lib/search/seforim/library_index_job.dart (_write noMerge open, _waitForMerge), seforim_backend.dart (makeRoomForLibraryBuild: libraryBuildBytes = db size, built files counted as free), engine lines.rs collect_garbage (Windows: mmapped files cannot be deleted, retried at next write/writer open)
next: build v44 library index headless (LibraryIndexJob.runHere in a flutter test), sample dir size every 5s; then cancel / kill mid-merge / second run
heartbeat: 2026-12-28T08:30:06Z (loop)
wip: wip/fix-8367 12da27ef8fb6ac3ba165311f285a8f6b0e85ec98
- run1: v44 fresh build on Linux = 1.92GB final, peak 4.14GB during merge (2.2x), no leftovers (runs/run1.tsv)
next: kill -9 mid-merge (killrun.sh kill1 60) then rerun job and check leftover removal; cancel mid-merge; Windows mmapped-delete path by code
heartbeat: 2026-12-28T08:45:08Z (loop)
done: prbody/8367-fix 1b9471ccd (NOT READY / NEEDS REPORT) 2026-12-28T08:50:46Z
