## PatchApplier: optional `maxDatabaseBytes` (FAT32 file size limit)

Refs Otzaria/otzaria#7057

### Problem
On a FAT32 volume a single file cannot exceed 4 GiB − 1. Before this change, an apply that grows `seforim.db` past that limit failed in the middle of writing:
- **WAL** (the app's path since Otzaria/otzaria@c04a853b6): `COMMIT` succeeds, the autocheckpoint writes the main file only up to the limit, and then `wal_checkpoint(TRUNCATE)` and `journal_mode=DELETE` fail with `disk I/O error`. The new data exists only in `-wal`, and every open retries the checkpoint and fails again.
- **DELETE journal**: `disk I/O error` mid-transaction leaves a hot journal that is rolled back on the next open. This is the slow startup in the #7057 report.

This was reproduced with `RLIMIT_FSIZE` on Linux using the same PRAGMA sequence.

### Change
- `PatchApplier.apply(..., int? maxDatabaseBytes)` sets `PRAGMA main.max_page_count = maxDatabaseBytes ~/ page_size` on the apply connection right before `BEGIN`. SQLite refuses the page that would cross the cap with `SQLITE_FULL` inside the transaction, before anything is written past it. The transaction rolls back, and the database file, its journal and its WAL stay as they were.
- That failure is thrown as the new `PatchApplyDatabaseSizeLimitException` (`extends PatchApplyException`, exported). It carries `maxDatabaseBytes` and the original `SqliteException` as `cause`. It is not a content mismatch, and a full download would hit the same limit.
- SQLite reports a real full disk with the same `SQLITE_FULL`. After a failed statement, `page_count` is already back to its value before that statement, so it can't tell the two cases apart. A real `ENOSPC` leaves less than a page free at that point, because the journal or WAL frames written so far still take space before `ROLLBACK`. The exception is therefore used only when `DiskSpaceProbe.freeBytesFor(dbPath)` reports at least 1 MiB free. Otherwise the original `SqliteException` is rethrown, as before.
- A subclass that overrides `apply` has to accept the new named parameter. The app's two test doubles get it in the companion app change.
- Without the argument nothing changes. The limit applies to the apply connection only. No `LibraryUpdaterMessages` member was added, so direct implementers of the messages contract keep compiling.

### Tests
- New in `test/patch_applier_test.dart` (group `maxDatabaseBytes (כונן FAT32)`):
  - WAL and DELETE: an apply that would grow the DB past the cap throws `PatchApplyDatabaseSizeLimitException`. The DB has the same logical hash and the same file size afterwards, with no `-journal` and no `-wal`.
  - A cap that the result fits under does not change the apply.
- `dart test` (whole package, run as root in a container):
  - this branch: 1071 passed, 10 skipped, 2 failed;
  - `main` 94e1bf1: 1068 passed, 10 skipped, 2 failed.
  - The same 2 tests fail on both because the container runs as root: `offline_library_db_recovery_service_test` "journal חם במסד מוגן-כתיבה…" and `patch_downloader_hardening_test` "קובץ שאי אפשר לסנכרן לדיסק…".
- `dart analyze lib test/patch_applier_test.dart`: no issues.

The patch is based on `main` (94e1bf1). It also applies cleanly on 1ad7567a3, the commit the app currently pins.
