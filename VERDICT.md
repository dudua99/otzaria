READY
NEEDS LIBRARY MERGE: PATCH-otzaria_library_updater.diff (on Otzaria/otzaria_library_updater main @ 97a89be → f6a908b locally: 2 commits, tests then change). After that merge the app branch needs ONE extra commit that sets pubspec.yaml `seforim_library_updater` ref to the merge commit (today 90067a37) + its pubspec.lock; the branch itself does not touch pubspec (no fork pin). Locally it was compiled and tested with an uncommitted path override.

Branch: perf/unpack-from-parts-size-unpack @ 7a1e23eed (base upstream/dev 4d8293300; dev b872addec adds only find-ref files → applies cleanly)
Commits: fe9f67345 tests (do not compile on dev: new API), 7a1e23eed change.
PR title: התקנה והורדה מלאה: חילוץ ה-DB ישירות מהחלקים, בלי עותק מחובר של 2.17GB
Updater PR title: PatchDownloader.downloadSplitParts — חלקים מאומתים לקריאה ישירה, בלי חיבור

## Before / after (real library v44-20261218123905, full DB 2,168,657,753 → 4,441,571,328 bytes; one core `taskset -c 0`; median of 5; harness measure_size_unpack_test.dart; raw lines in measure.log)
Scope = from "download bar at 100%" (parts on disk with their verified markers, 0 network requests in both) to the unpacked temp DB. quick_check after it is identical in both and not included.
| | before (join + unpack) | after (unpack from parts) | change |
|---|---|---|---|
| logical bytes read | 4,337,608,134 | 2,168,836,259 | −2,168,771,875 (−50%) |
| logical bytes written | 6,610,230,707 | 4,441,572,864 | −2,168,657,843 (−33%) |
| physical disk read (page cache warm) | 2,168,705,024 | 45,056 | the joined copy had to be read back from disk |
| wall, 1 core | 32,277 ms | 30,827 ms | −1,450 ms (−4.5%) on a cached SSD; on a 100 MB/s HDD the 4.34 GB are ~43 s (assumed, same basis as FIRST-INSTALL.md) |
| CPU, 1 core | 30,290 ms | 29,770 ms | −520 ms (the join copy); weak ×2.5 ≈ −1.3 s |
| peak disk during install | 6.61 GB (archive 2.17 + DB 4.44; 4.34 while joining) | 6.61 GB (parts 2.17 + DB 4.44) | same; the space check's download peak 2×2.17 → 2.17 GB (the total it demands, max(peak, archive+DB), stays 6.61) |
| unpacked DB | sha256 71fa24b0…5c2b | `cmp` identical | — |
Why CPU barely moves: both paths hash the whole archive once (before: in the join; after: in the same read as the unpack). On Linux the updater's FastSha256 has no native backend (BCrypt on Windows, CommonCrypto on macOS) and falls back to package:crypto, so here the hash dominates both. The win is disk traffic, which matters most on the old HDDs of weak machines. The note's "~5.7 s CPU weak" assumed the hash disappears — it does not, it moves.

## Safety checks (real v44 data, plus unit tests)
- whole-archive size + sha256 still checked, on the bytes the decoder read; the DB is published only after they match (extractor throws before `_writeDbAtomically` renames), then quick_check as today. zstd XXH64 stays.
- one flipped byte in the middle of part 2, marker re-recorded (coarse-mtime case): zstd checksum → FormatException, no DB file left; invalidateSplitParts → retry downloaded ONLY part 2 (2 requests to part-001: a range try + full GET; 0 to part-000), output `cmp`-identical.
- old joined archive + sidecar left by the current code (user upgrades in the middle): adopted, 0 requests, `cmp`-identical (it is hashed once more, as today's adoption does).
- cancel: updater test (parts kept, resume without re-downloading part 0) and extractor test (cancel between parts: no output, parts kept). Cancel/disk errors do not invalidate the parts (only FormatException / PatchDownloadException do).
- Windows: each part is closed before the next is opened and before deletion; deletion happens after the extractor returned.
- progress/ETA: the join phase is gone from the plan (no "מחבר חלקים…" in this flow); download 100% → extraction phase; no new texts. Extraction progress is by compressed bytes read over all parts, so the bar does not jump.

## Candidates
| idea | decision |
|---|---|
| A: unpack straight from the verified parts | DONE (this branch + updater patch) |
| skip the extra hash when adopting an old joined archive | not done: rare transition only, keeps today's behaviour |
| B: unpack while downloading | question for maintainers (BODY "להחלטת המתחזקים"), not implemented |
| native sha256 on Linux | out of scope (updater hashing backend) |

## Tests
- updater: new test/split_parts_download_test.dart 9/9; split_* + resume/cleanup files 66/66; full suite 1157 pass, 2 fail that fail identically on 97a89be (root user in this container: read-only file checks).
- app: new test/utils/file/zstd_parts_extraction_test.dart 5/5; empty_library_bloc_test 75/75 (incl. new hash-mismatch test); download_space_test 8/8; library_update_repository_test: all pass except 4 that fail identically on dev (root user: blocked folder / SQLITE_READONLY); wide run of test/empty_library test/library_update test/utils test/attached_libraries test/plugins test/external_catalog: 9,373 pass, 80 skipped, 6 fail — those 4 + library_package_import_bloc_test "כשל ניקוי גיבוי לאחר commit" + plugin_bridge_adapter_test "כשל באמצע הכתיבה אינו פוגע בקובץ הקיים"; each of the 6 fails identically on untouched dev in this container (root user).
- net lines in lib: +209 (extractor multi-source + public API + stub ≈ +100, bloc ≈ +45, repository ≈ +55, space −2). Over the +40 guideline: the unit is an owner size task with a fixed design (two call sites + safety paths), the number is 4.34 GB of disk traffic per install.

ANDROID: same code path (empty_library_bloc); nothing platform-specific added. Not run on a device.
