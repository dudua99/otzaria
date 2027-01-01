claim: speed89 (perf)
worker: 00-B
time: 2027-01-01T20:23:14Z
instructions: WORKER.md + FIX.md + notes/jan01.md sections speed89, speed81, speed43-45, 11:10Z, 18:25Z
plan: measure what is read/built/closed again after a library swap v44->v45 with an open book + search tab; only work that goes away, no new state.
wip: wip/fix-speed89 (not yet)
done so far: -
next: read older TABLE.tsv (speed81.., libupd*), set up dev
2027-01-01T20:27:07Z progress:
- approach: real app, mirror-folder update v44->v45 (harness of libupd0101 on wip/fix-libupd0101: StartLibraryMirrorUpdate), open text book + search tab, local probe counters at every step after the swap (refreshAfterDbUpdate, RefreshLibrary, reopenIndex, SeforimBackend._follow/_sync, buildBookOrder, dropOrphaned/dropHidden, companion pdf, search re-run, rebuilds)
- older rows read: speed48 (startup after a replaced file: no change; 2nd line scan 0.2% declined) -> not measured again
- env: Flutter 3.50.4 /opt/flutter, v44 db + patch-v44-v45 downloading to /tmp/w/lib and /tmp/mirror
next: probe diff, linux debug build, MODE=v44 index build (~27 min), then MODE=upd with counters
2027-01-01T20:31:49Z progress:
- wip: wip/fix-speed89 cc4d68d8f (measure89/: all_probes.diff = local probe, s89_test.dart harness, run89.sh, setup.sh, env.sh, fetch_real_library.sh (v44 = schema7), mirror json)
- running: run89.sh v44 (linux debug build + index build on v44, ~30 min); data root /root/.local/share/otzaria, clean v44 copy /tmp/w/lib/v44-20261218123905/books
- candidate from the code: resetLibraryRuntimeState clears _lastSuccessfulLibrary, so LibraryBloc._runRefresh's snapshot may be null -> every book "new" (probe libbloc.snapshotNull)
next: snapshot data root after v44, run89.sh upd, read /tmp/w/out/p89-60s.json
heartbeat: 2027-01-01T20:46:51Z (loop)
heartbeat: 2027-01-01T21:01:53Z (loop)
2027-01-01T21:03:51Z progress:
- v44 index built 1531s; snapshot /tmp/w/snap (cp -a back to /root/.local/share/otzaria to repeat)
- running: run89.sh upd (output /tmp/w/out/p89-60s.json, p89-all.json, log-upd.txt)
next: read counts, decide
heartbeat: 2027-01-01T21:16:56Z (loop)
2027-01-01T21:31:55Z progress:
- ROOT: after the swap the catalog is built twice: search tab parasha labels (tantivy_search_results.dart _buildResultsContent post-frame -> resolveBookForIndexedPath -> DataRepository.library) during LibraryBloc refresh, then reloadLibrary. ~340-400 ms each (run2 stack in wip measure89/run2)
- branch perf/afterupdate-0101 @ de7b9e7b4 (test 478ba5cde fails on dev, fix de7b9e7b4), pushed
- running: run 3 = same scenario with the fix (probe worktree /home/user/p89)
next: compare fs.getLibrary counts, related tests branch vs dev, analyze/format/ui_lint, merge-tree, result
heartbeat: 2027-01-01T21:31:58Z (loop)
heartbeat: 2027-01-01T21:47:00Z (loop)
2027-01-01T22:01:48Z done: prbody/speed89-fix 10c77ac (READY, branch perf/afterupdate-0101c @ 0dd4c2e8d)
