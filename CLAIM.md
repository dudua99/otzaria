claim: fix-size-unpack
time: 2026-12-24T08:26:23Z
worker: 99-U10
instructions: WORKER.md + notes/size-unpack.md + notes/size.md + notes/btn.md s0 + prbody/size-download-fix
wip: wip/fix-size-unpack (none yet)
next: setup (flutter, clone otzaria_library_updater @97a89be), read patch_downloader.dart + zstd_stream_extractor_io.dart
heartbeat: 2026-12-24T08:28:58Z
done so far:
- read updater patch_downloader.dart (downloadSplitToFile/_joinParts), app zstd_stream_extractor_io.dart, empty_library_bloc download/extract, library_update_repository _applyFullDownload, download_space.dart
- plan: updater downloadSplitParts (returns ordered source paths; legacy joined archive -> [destPath]) + static invalidateSplitParts/deleteSplitDownload; app: ZstdStreamExtractor parts extractor (sha256+size of whole archive in same read), separate injectable parts extractor in bloc + repository, space estimate peak=size-reusable
next: updater tests + implementation in a clone of Otzaria/otzaria_library_updater @97a89be
heartbeat: 2026-12-24T08:38:12Z
done so far:
- updater patch READY in wip/fix-size-unpack PATCH-otzaria_library_updater.diff (base 97a89be): downloadSplitParts + invalidateSplitParts + deleteSplitDownload, 9 new tests pass, full updater suite: only 2 failures that also fail on base (root user)
- app: ZstdStreamExtractor.extractPartsToFile (+ decompressPartsForTest), test/utils/file/zstd_parts_extraction_test.dart 5 pass (app-wip.patch in wip)
- local env: pubspec_overrides.yaml (copy of dependency_overrides + seforim_library_updater path override), apt libgtk-3-dev needed for flutter test
next: empty_library_bloc (parts extractor param, sourcePaths, drop joinPhase, invalidate on mismatch, delete parts after success), download_space peak, library_update_repository full download, tests
heartbeat: 2026-12-24T09:12:12Z
done so far:
- app bloc + repository + download_space done; tests: new bloc test (hash mismatch keeps parts, retry w/o network), repository split test via parts extractor, download_space expectations; 4 repo failures pre-exist on dev (root)
- real v44 measured (5 runs each, taskset -c 0): after 30.8 s / before 32.3 s wall median; CPU ~same (Linux uses pure-Dart sha256 in both); bytes read 2.17 GB vs 4.34 GB, written 4.44 GB vs 6.61 GB; cmp out-after.db out-before.db SAME; legacy joined archive adopted (0 requests); corrupt byte in part 2 -> zstd FormatException, no DB, retry fetched only part 2
- harness /tmp/w/measure_size_unpack_test.dart -> will be in prbody
next: wide test run (running), clean branch perf/unpack-from-parts-size-unpack from upstream/dev (2 commits), prbody/size-unpack-fix
done: prbody/size-unpack-fix 3f11e07 (branch perf/unpack-from-parts-size-unpack @ 7a1e23eed) 2026-12-24T09:21:59Z
