# size-growth qa — independent check of perf/compact-library-after-delta (24.12, TOP PRIORITY, owner asked to implement)
Rules: notes/size.md + QUALITY FIRST. NOT by the session that ran size-growth. No PR, no comments, no workflow runs in Otzaria repositories.

What changed since the worker's version: everything is in the APP now, nothing in otzaria_library_updater (its patch in wip/fix-size-growth is dropped).
- The tight size is not estimated: `fullDbSizeProbe(plan.fullDbAsset)` (18 bytes of the zstd header of the full download of the same version), asked before the first step.
- `_compactIfSwollen` in library_update_repository.dart: only when the file is ≥ 1.08 × that size and there is room; `VACUUM INTO <db>.new` in an isolate while readers go on; the library is closed only for the rename; mtime/size/-wal/-journal are compared before the rename; `.new` is already deleted at startup by EmptyLibraryBloc.recoverOrphanedDbBackup.
- Coordinator's numbers on Windows (busy computer, 81-86% RAM): real swollen v44 4,909,400,064 → 4,441,817,088 B; the copy 66 s, 588 reads of 51 rows during it, worst 298 ms; schema, row counts of all tables and md5 of 6 tables equal.

## To do
1. Read the diff as a hostile reviewer: anything that can lose or damage the library, or make a finished update look failed? (exceptions outside the try; an update inside another window; the background vectors/index stage that starts after the update; Android; a FAT32 drive; a library on a network drive; a read-only file; a second program that opens the file between the check and the rename.)
2. End to end with the app's own code (flutter test harness calling LibraryUpdateRepository.applyDeltaPlan, real files): fresh v40 → the published weekly patches one by one up to v44 (they were in the first run: 40-41, 41-42, 42-43, 43-44), fullDbSizeProbe = the real size of each fresh version. After each: size, compacted or not, logical hash accepted; the patch AFTER a compaction must apply and its hash must match.
3. Content: hash of every table (all rows in rowid order), of the schema and of `PRAGMA user_version/application_id/page_size/encoding/auto_vacuum`, swollen against compacted. Tables without INTEGER PRIMARY KEY: rowids unchanged?
4. Cuts: kill -9 during the copy, right before and right after the rename; disk full in the middle (small tmpfs/quota); then a normal start: the library opens, `.new` is gone. A holder that keeps the DB open during the whole run.
5. Time: how long the copy takes on normal and on weak (1 core at 40%, disk 100 MB/s) and what a reader feels meanwhile: opening a book, scrolling, in-book search, find-ref, against the same without the copy. If reading becomes noticeably worse on weak, say so with numbers and propose the smallest remedy (e.g. a higher threshold, a lower priority of the isolate's thread). Peak memory.
6. How often will it run? Simulate from the real chain: growth per week against the 8% threshold.
7. Is the compacted file as fast or faster (commentary list of a big book, TOC, a page of lines, cold and warm)?
8. Existing tests: test/library_update, test/migration/database, test/empty_library – branch against dev.
Result: prbody/size-growth-qa with VERDICT.md and a Hebrew BODY.md for the PR (title "עדכון ספרייה: אחרי עדכון שבועי הקובץ חוזר לגודל של הורדה מלאה (כ-470MB פחות)"), Refs #1692. Facts only, both sides of the numbers, what was not checked.
