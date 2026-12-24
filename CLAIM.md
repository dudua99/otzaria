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
