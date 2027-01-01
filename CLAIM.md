claim: fix-libupd0101 2027-01-01T19:27:13Z worker 00-C
instructions: WORKER.md + FIX.md + notes/jan01.md section libupd0101
next: read notes of firstup0101/SHOTS.md, get library v44 + v45, build real app
2027-01-01T19:32:41Z progress:
- GitHub Actions route not available to this run; api.github.com and github.com/releases/latest are 403 here -> app's mirror-folder update (StartLibraryMirrorUpdate) on a local Linux build
- v45-20261229144852 has patch-v44-v45.db.zst (+manifest); v45 is schema8
- library map: notes relocate lazily by content (PersonalNotesService.loadNotes/NoteLocator); bookmarks/history have no remap (Bookmark.index)
next: Linux build env per notes/linuxshots/SHOTS.md (Flutter 3.50.4), pick 5 books with moved lines (v44.db vs v45.db in /tmp/lib)
2027-01-01T19:42:31Z progress:
- Linux debug build OK (dev 0f5df3b1c, Flutter 3.50.4, env per SHOTS.md; WPE 2.48.7 sha aba3c899...)
- 5 books with moved lines v44->v45: 3552 7617 3704 3655 2853 (marks: moved + changed-text line)
- mirror folder: v45 patch-v44-v45.db.zst (sha a22bdab6...) + manifest, releases.json with v45 as stable
- harness integration_test/libupd0101_test.dart MODE=v44|upd|after (local, will be on wip/fix-libupd0101)
running: MODE=v44 (index build on v44 ~25 min, then notes/bookmarks/history)
next: snapshot data root, MODE=upd, MODE=after, compare with v45.db
heartbeat: 2027-01-01T19:57:34Z (loop)
heartbeat: 2027-01-01T20:12:36Z (loop)
heartbeat: 2027-01-01T20:27:39Z (loop)
2027-01-01T20:30:21Z done: prbody/libupd0101-fix da8604d6c (READY, check; faults wip/libupd-1 1ed3c4d5a, wip/libupd-2 50025fa8f, wip/libupd-3 01297098a; tools wip/fix-libupd0101 7dec53bb3)
