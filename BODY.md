# 8045i — #8045 attached library indexed twice (NOT READY: needs the run blocks of the report)

Base: upstream/dev 5d9aabf7e. Worker 99-U8, 23.12.

## What decides the cause
On dev (since 3f6049e84 / 247bd6c4b, 2–3.12) every slow "Indexing run" block in errors.txt also carries `Work times` per stage, the counters and the `Resources:` decisions. The reporter's build (0.9.98+99803, a dev build from after those commits) writes them, but the coordinator note quotes only Duration/Processed/Indexed. Those lines answer the question directly, so no cause is guessed here:

| line in run B (10:08:34–10:18:32) | means |
|---|---|
| `scan:` > 0 | run B was a CHECK run: the attached DB was reported as changed (`contentChangedSlugs`: size/mtime fingerprint of the .db file changed → `RefreshLibrary(changedAttachedSlugs)` → `buildRefreshIndexingPlan` turns all 3378 books into `check`), and `StampChangeDetector` then found every book changed (metadata hash or text hash differs) |
| no `scan:` | run B was a NEW-BOOKS run (`RunIndexing(books: 3378)`) — a second refresh reported the same books as new, and `isBookIndexed` was false for all of them after run A (indexed list not re-read / read failed) |
| `Recovery at start: true` | crash-canary recovery mode (book-by-book, no batch) — explains slowness, not the repeat |

For the 4 books / 301 s and 54 books / 84 s runs: the `preparation` / `commit` / `optimize` times show whether the fixed cost is resource prep + cache warm-up, the commit/merge of a ~16k-book index, or the final optimize; `Resources:` shows economy mode (2 CPUs / 6 GB → automatic economy is expected).

## What was checked on dev (real native engine, flutter test)
- Experiment `test/indexing/attached_double_index_8045_test.dart` (branch `wip/fix-8045i` 42597388b, not for a PR): 50 attached books (`db:mine:<id>`) go through the REAL path: `LibraryBloc` refresh before/after attach → `buildRefreshIndexingPlan` → `IndexingRepository.runIndexing` on a real `SearchEngine`. Run A: 50/50 indexed. Then the same refresh with `changedAttachedSlugs: {'mine'}` (what an attached file whose size/mtime changed produces): plan = check of 50 books, `🔎 בדיקה: 50 ספרים, 50 בטביעת טקסט, 0 השתנו` → 0 re-indexed. So the generic attached-change path does NOT re-index unchanged books on dev (Dart text path, no DB contentHash).
- Catalog of a REAL attached DB in `mergeIntoLibrary` placement (fixture seforim.db + attached DB, `DatabaseLibraryProvider.buildLibraryCatalog` twice): keys and category paths (the indexed facet) identical between builds, so the "moved books" path does not fire by itself.
- Attached DBs are opened read-only (`openUntrustedReadOnlyDatabase`, immutable for WAL), so the app itself does not change the file's mtime.
- Not reproduced here: the user's own 3378-book DB (schema unknown: with/without `book.contentHash`), the engine-side batch path for attached books (`addLibraryBooks`, needs the host API), and a 16k-book library + 6 GB RAM. Without the stage lines any of these would be a guess.

## Next step after the report lines arrive
- `scan` present → build an attached DB with the same schema as the user's (contentHash or not) and run check through the engine batch path; compare the metadata/text hash the batch writes with what `StampChangeDetector` computes.
- no `scan` → find the second refresh (timeline) and why `indexedFilePaths` lacked the 3378 keys after run A (`reopenIndex` in `_runRefresh`, #7676 path).

No code change, no PR.
