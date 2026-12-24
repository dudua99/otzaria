# size-download — from "install" to "ready" (library v44-20261218123905, app upstream/dev 4d8293300, otzaria_library_updater 90067a37)

Measured: bytes exactly (release sizes and files); CPU on ONE cloud core (`taskset -c 0`, file in page cache, `measure_first_install.sh`).
`weak` = one core at ~40% → CPU column ÷ 0.4. Disk seconds are NOT measured: they are bytes ÷ an assumed 100 MB/s old hard disk, given only to compare the steps.

## 1. First installation, in-app (empty_library_bloc `_onDownloadRequested`: three assets downloaded one after the other, then extracted one after the other)
| step | file | bytes read | bytes written | network @10 Mbit/s | CPU 1 core (measured) | CPU weak | disk @100MB/s (assumed) | code |
|---|---|---|---|---|---|---|---|---|
| download DB parts, sha256 of each part while streaming | seforim-schema7.db.zst.part-000/001 | – | 2,168,657,753 | 1,735 s (28.9 min) | 1.93 s (sha256) | 4.8 s | 22 s | updater `downloadSplitToFile` → `downloadToFile(expectedSha256: part.sha256)` |
| join parts into one archive + sha256 of the whole | `<tmp>.zst.joining` → `<tmp>.zst` | 2,168,657,753 | 2,168,657,753 | – | 0.76 s (copy) + 1.53 s (sha256) | 5.7 s | 43 s | updater `_joinParts` (Dart, 1 MB buffers, isolate) |
| download catalog | otzar-HB_catalog.db.zst | – | 6,359,212 | 5 s | ~0 | ~0 | 0.1 s | |
| download lexical | lexical-v2.db (not compressed) | – | ~77 MB | 62 s | ~0 | ~0 | 0.8 s | |
| unpack DB | `.zst` → `seforim.db` temp | 2,168,657,753 | 4,441,571,328 | – | 9.28 s | 23.2 s | 66 s | `ZstdStreamExtractor.extractToFile` (libzstd, checks the frame's XXH64) |
| `PRAGMA quick_check` of the unpacked DB | seforim.db temp | 4,441,571,328 | – | – | 8.47 s | 21.2 s | 44 s | `requireHealthyDatabase` (isolate) |
| rename into place, delete archive | | – | – | – | ~0 | ~0 | ~0 | `_writeDbAtomically` |
| copy lexical from temp to the library while hashing it again | lexical-v2.db | ~77 MB | ~77 MB | – | <0.1 s | 0.2 s | 1.5 s | `_copyDownloadedFile` |
| **after the progress bar of the download reaches 100%** | | **8.86 GB** | **6.69 GB** | | **20.0 s** | **50 s** | **~155 s** | |

Peak disk: 4.34 GB while joining (parts + joined archive), **6.61 GB while unpacking** (joined archive 2.17 + DB 4.44), plus the catalog and the lexical file.
After a cut: each part resumes with `Range` (sidecar + If-Range); a cut in the join restarts the join from the kept parts; a cut in the unpack restarts the unpack from the kept archive; the quick_check restarts.

## 2. The prebuilt search index (1,994 MB, `otzaria-library-index.tar.zst`, two parts)
Not offered in the in-app first installation: only the download helper / Windows installer packages (`library_package_importer.dart`, commits 41fa28949 "ביטול המתקין המאונדקס הנפרד (#1890)", 069592855, ab1b8c7ee). Everyone else builds the index on the device in the background after installation.
The on-device build time on `weak` was NOT measured here (it needs the app's indexing pipeline over the full library — a long run that this unit did not do). The only figure in our notes is a user report on a normal machine: 8,270 books re-indexed in 6 minutes (notes/7676r.md). → `NEEDS MEASUREMENT` on the action probe (btn-harness) before comparing with offering the 2 GB prebuilt index.

## 3. Weekly update (patch v43→v44: 27 MB)
| step | bytes | note |
|---|---|---|
| download the patch, sha256 while streaming | 27 MB | updater `StreamingPatchDownloader` |
| apply the patch inside seforim.db | changed pages only, one SQLite transaction (WAL) | no copy/backup of the DB (`beginApply(createBackup:false)`) |
| verify the result before COMMIT | the logical content hash of every CHANGED table (`LibraryChainVerification.perTransaction`, `partial: true`, `verifyTableBytes`) | NOT measured here: when line_content is among the changed tables, the hash reads that whole table (1.7 GB); needs the updater run on weak with a real v43 DB + patch — next for btn-harness |
| full download fallback (no patch chain) | same as section 1, plus `quick_check` ("~5.5GB") before replacing | `library_update_repository.dart` `_applyFullDownload` |

## 4. Candidates (all of them change otzaria_library_updater or a safety check → none is implemented here)
| # | idea | saves after the bar reaches 100% (weak) | peak disk | who changes | risk | decision |
|---|---|---|---|---|---|---|
| A | unpack straight from the verified parts (`cat parts \| zstd -d` gives the same bytes, measured), computing the whole-archive sha256 in the same read | 4.34 GB of I/O (~43 s at 100MB/s) + 5.7 s CPU = ~25% of the post-download wait | parts 2.17 + DB 4.44 = 6.61 GB (same) | otzaria_library_updater (`downloadSplitToFile` gets a "parts only" mode) + empty_library_bloc + library_update_repository (full fallback) | resume logic of the join is replaced by "parts are the archive" | NEXT (package change) |
| B | unpack while downloading (decode the network stream while the compressed bytes are still written for resume; after a cut, decode again from the start of the local file) | the whole unpack (23 s CPU + 66 s I/O) moves under the 29 min download → post-download wait ≈ quick_check only | same (the compressed file must stay for resume) | updater + bloc; progress/ETA phases | bigger change; two writers on the disk at once on an HDD | QUESTION.md |
| C | drop `quick_check` after a fresh unpack whose archive sha256 AND zstd XXH64 already passed | 21 s CPU + 4.44 GB read (~44 s) | – | app (2 places) | it is the only guard against a local write error; deliberate safety (comments in both places) | QUESTION.md |
| D | lexical: rename the verified temp file instead of copying + hashing again | ~77 MB write + read (~1.5 s) | -77 MB | app `_copyDownloadedFile` | temp may be on another volume (Android SAF) | NEXT (too small alone) |
| E | `zstd --long=27` for the release | -20.5 MB (1.2 s at 10 Mbit) | – | SeforimLibrary | +120 MB RAM while unpacking on 4 GB machines | rejected (prbody/size-db-fix, IDEAS #6) |
