claim: fix-size-download
time: 2026-12-24T08:13:40Z
worker: 99-U9
instructions: WORKER.md + notes/size.md (section size-download) + notes/round24.md + notes/btn.md
wip: none yet
next: read app lib/library_update, lib/empty_library, lib/migration download/unpack code; table of first install
heartbeat 2026-12-24T08:16:08Z: first-install flow mapped (empty_library_bloc _downloadAsset/_extractAsset, otzaria_library_updater@90067a37 downloadSplitToFile: parts with streaming sha256 -> join copy + whole sha256 -> zstd extract -> quick_check). Measured 1 core: sha256 parts 1.93s, join cat 0.76s, sha256 joined 1.53s, zstd -d 9.28s, quick_check 8.7s. Peak disk 6.61GB (joined archive + DB). next: write FIRST-INSTALL table + candidates + QUESTION, prbody/size-download-fix (SCOUT DONE likely: wins need the updater package + maintainer decision).
done: prbody/size-download-fix 5ae1a9c 2026-12-24T08:17:46Z
