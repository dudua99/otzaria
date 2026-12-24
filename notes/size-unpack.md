# size-unpack - first install and full update: unpack straight from the verified parts (24.12, owner task)

Source: prbody/size-download-fix (FIRST-INSTALL.md section 4, candidate A). Read it first; also notes/size.md and notes/btn.md section 0.
Today: `downloadSplitToFile` (otzaria_library_updater, lib/src/services/patch_downloader.dart:708) downloads and verifies each part,
then `_joinParts` copies 2.17 GB into one archive while hashing it, and then the app unpacks that archive.
Wanted: no joined copy. The app reads part-000, part-001 ... one after the other into the zstd decoder, and the sha256 of the WHOLE
archive is computed in the same read. Saves 4.34 GB of disk traffic and ~5.7 s CPU on a weak machine, after the bar is at 100%.

## Two deliverables
1. `PATCH-otzaria_library_updater.diff` on Otzaria/otzaria_library_updater `main` @ 97a89be (tests first, then the change).
   A new additive method (for example `downloadSplitParts` that returns the verified part paths) or a parameter; every present caller and
   test keeps working. Reuse the present body: lock, resume tokens, cancel, progress callbacks. Don't duplicate `_downloadSplitToFileLocked`:
   extract what is common. CHANGELOG entry in the style of the file.
2. App branch from upstream/dev: `ZstdStreamExtractor` (lib/utils/file/zstd_stream_extractor_io.dart) accepts several source files,
   `empty_library_bloc.dart` (~2035 download, `_extractAsset`, `asset.joinPhase` in the ETA) and `library_update_repository.dart` (full download)
   use it. pubspec ref is NOT changed in the branch: the PR waits for the merge in the updater (never point at a fork). To compile and test use a
   local path override that is not committed; write in VERDICT line 2 exactly which ref must be set.
   Check the other users of a split download (`grep downloadSplitToFile|downloadAsset`): download helper, installer packages, index archive (tar).

## Safety: nothing may be weaker than today
- Whole-archive sha256 and size are still checked. The unpacked file goes to its place ONLY after the hash matched (it is unpacked to a temp
  file, as today). On mismatch: delete the temp DB, invalidate the part markers exactly like `_joinParts` does today, and offer the same retry.
- quick_check stays. Zstd's own XXH64 stays.
- Cut/cancel at any moment (during a part, between parts, during unpack, app killed): the verified parts stay, nothing is downloaded twice.
  Today, after a finished join, only the archive exists; users who upgrade in the middle have a joined `.zst` + sidecar: it must still be adopted.
- Peak disk must not grow. Check the free-space estimate code (search for the archive size counted twice) and lower it only if it is really lower.
- Progress/ETA text: the join phase disappears, the bar must not jump back. No new texts.
- Windows: file handles closed before delete/rename; long paths as today.

## Proof
Before/after with `measure_first_install.sh`-like numbers on the full v44 (bytes read/written, CPU on one core, peak disk), `cmp` of the
unpacked DB, and tests: corrupt byte in part 2 → clear error, parts re-verified, no DB published; cancel during unpack → resume without network;
old joined archive adopted; single-file asset unchanged. Result prbody/size-unpack-fix. Independent QA after it.
Question for the maintainers (goes in the PR body, don't implement): unpack while downloading (candidate B).
