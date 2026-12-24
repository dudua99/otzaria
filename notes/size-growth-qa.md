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

## HANDOVER 20:05 (the first QA worker, 99-U8, stopped at 17:00Z by the usage limit; its claim is in claim-old/qa-size-growth-2412-2). Continue, do not start over.
Harness and review notes are in wip/qa-size-growth (6805de7 or later). DONE and valid (branch @30bcd4834, Linux container):
- Hostile review of the lib diff: no finding. The size probe never throws (catches all, 8 s) and the zstd frame size = the full DB size on the real v42/v43/v44 assets (4,623,663,104 / 4,424,515,584 / 4,441,571,328).
- Real chain, real patches: fresh v42 -> patch 42-43 (resultHash MATCH, 4,792,991,744 B = 8.3% over fresh, so the compaction triggers) -> writeCompactLibraryCopy + rename 11.5 s -> 4,424,450,048 B -> patch 43-44 on the compacted file: resultHash MATCH (4,628,381,696 B). So the next weekly update works on a compacted file.
- Swollen vs compacted v43: all 47 tables, schema and pragmas identical (tabhash.py: 54 keys, differences {}); rowids of the 17 rowid-only tables identical (gaps kept). No library code reads rowids of tables that VACUUM could renumber; the logical hash orders by id / all columns.
- Reader-like queries, 20 pages, median of 3: swollen cold toc 2.7 / page 3.1 / commentary 6.4 ms, compact cold 3.1 / 3.3 / 6.7 ms; warm the same (1.3 / 0.7 / 1.3 swollen; compact warm was cut in the log). REPEAT this once with more runs and alternating order: 3 samples cannot tell 0.2-0.4 ms from noise, and "no slower" must be shown.
LEFT:
1. Existing tests test/library_update test/migration/database test/empty_library: branch vs dev (was running, no result seen). `apt-get install libgtk-3-dev` is needed first, otherwise the build of atk-sys fails.
2. Reading queries repeated (above); one weak profile run: copy time and the longest wait of a reader query DURING the copy (Windows, busy PC: copy 66 s, 588 reads, worst 298 ms).
3. Failure cases by code or test: not enough space, app closed in the middle of the copy (.new left -> removed at the next start), file changed during the copy, library on a link, user starts a second update during 'compact'.
4. VERDICT + BODY in prbody/size-growth-qa (Refs #1692).
