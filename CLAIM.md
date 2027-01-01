claim: fix-libupd0101 2027-01-01T19:27:13Z worker 00-C
instructions: WORKER.md + FIX.md + notes/jan01.md section libupd0101
next: read notes of firstup0101/SHOTS.md, get library v44 + v45, build real app
2027-01-01T19:32:41Z progress:
- GitHub Actions route not available to this run; api.github.com and github.com/releases/latest are 403 here -> app's mirror-folder update (StartLibraryMirrorUpdate) on a local Linux build
- v45-20261229144852 has patch-v44-v45.db.zst (+manifest); v45 is schema8
- library map: notes relocate lazily by content (PersonalNotesService.loadNotes/NoteLocator); bookmarks/history have no remap (Bookmark.index)
next: Linux build env per notes/linuxshots/SHOTS.md (Flutter 3.50.4), pick 5 books with moved lines (v44.db vs v45.db in /tmp/lib)
