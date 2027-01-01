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
