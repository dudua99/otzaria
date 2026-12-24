# btn-readerB2 — the rest of the reader buttons, area B (24.12 21:36, coordinator)

Continues btn-readerB: copy prbody/btn-readerB-fix FILES.tsv + ACTIONS.tsv and go on, do not start over.
1. Read to the end every file marked no / partial (first: lib/text_book/view/text_book_screen.dart from line 1600, then the menus, text_correction_editor, book_source_dialog, text_display_*).
2. Measure rb6 (the submenus of the right click menu) and TextBookDisplayPanel, which rebuilds on every bloc state while it is open (no buildWhen).
3. The right click menu itself is fixed in btn-readerA (goes out with btn-reader3): do not fix it twice.
A candidate: >=20% AND >=20 ms of a real action on weak, or a very small change that removes a proven needless rebuild/read (then weak interleaved, not worse).
Rules notes/round24.md + notes/btn.md section 0. Result prbody/btn-readerB2-fix. No PR, no comments.

## Added 23:03 (24.12) from btn-nav4 (prbody/btn-nav4-fix)
- Measure with perf/action-probe-btn @ 86f7a0766 or later: use `_settledBook` before every reader action. An action clicked ~0.7 s after opening a book falls into the tail of the opening and shows ~14,000 widgets that are not its own.
- "Open a book" builds the whole TextBookScaffold 6-8 times (weak: ~21,000-24,000 widgets, UI CPU ~500 ms). btn-nav4 tried to keep unchanged reader lines when late content ranges / links arrive: < 20% and no time gain → rejected, do not repeat. Worth checking instead: which bloc states rebuild the parts AROUND the lines (toolbar, side pane, scaffold) that did not change.
