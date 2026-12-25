g2 (39 data-layer files, all read, 0 real handlers). Findings (to verify):
- service:28/:37 loadNotes reads notes twice per book open WHEN the book has text notes (second read deliberate, da6aaa503 comment: import writes before notifications); repo:67 refresh:true re-reads book content.
- bloc:33-35/:71 own write -> _StoredNotesChanged -> loadStoredNotes again; bloc:29 'debounce' comment but restartable() on sync handler does not debounce.
- state:207-235 Equatable props deep-compare 4 note lists per emit.
- edit_personal_note_location.dart:45/:86 book content read 2-3 times on 'change location'; :58 toc only re-read when caller passes null.
- personal_notes_book_key.dart:216 _candidates copies getIndexableBooks() per lookup (O(all books)); personal_note_source_link.dart:8 per note.
- read_worker_io:64/87 new isolate + sqlite open per notes search query (off UI thread).
- import: N+1 getNote, no transaction (once per import).
- open_personal_notes_target:26 always LoadPersonalNotes even same book.
