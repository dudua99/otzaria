# btn-readerB2 — the rest of the reader buttons, area B (24.12 21:36, coordinator)

Continues btn-readerB: copy prbody/btn-readerB-fix FILES.tsv + ACTIONS.tsv and go on, do not start over.
1. Read to the end every file marked no / partial (first: lib/text_book/view/text_book_screen.dart from line 1600, then the menus, text_correction_editor, book_source_dialog, text_display_*).
2. Measure rb6 (the submenus of the right click menu) and TextBookDisplayPanel, which rebuilds on every bloc state while it is open (no buildWhen).
3. The right click menu itself is fixed in btn-readerA (goes out with btn-reader3): do not fix it twice.
A candidate: >=20% AND >=20 ms of a real action on weak, or a very small change that removes a proven needless rebuild/read (then weak interleaved, not worse).
Rules notes/round24.md + notes/btn.md section 0. Result prbody/btn-readerB2-fix. No PR, no comments.
