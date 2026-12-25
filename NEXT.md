# btn-notes — next (measured, not done in this run)

| # | action | where | number | idea | why not now |
|---|---|---|---|---|---|
| 1 | print dialog open, whole book in range | printing_screen.dart:1509-1535 (_renderBlocksToPdf) | base PDF ~430 ms after blocks (normal), fonts reloaded+parsed every regeneration | keep font bytes per family in the state, build pw.Font inside the isolate | needs its own measurement; inside #8140/#3036 hunks? check |
| 2 | notes manager open (weak) | personal_notes_screen.dart: 3 full-screen setStates on open (initState invalidate, catalog, query) | 12,323 widgets; max_build 42-65 ms weak | fold the catalog setState into the query setState when both arrive in one frame | frames order changes (tree appears with the cards) -> UI decision |
| 3 | notes search typing | personal_notes_screen.dart:150-156 (_invalidateSearch clears hits) | 7,891-7,998 widgets per keystroke, cards remount | keep old hits until the new page arrives | removes the spinner flash -> UI change, owner decision |
| 4 | notes pane + reader scroll | personal_notes_sidebar.dart:349 | NotesSearchHeader 744-1,085 widgets per scroll (5 rebuilds) | rebuild header/list only when the filtered set changes | ~10% of the scroll's widgets; the rest is the reader TOC (btn-reader) |
| 5 | reader scroll (any pane) | reader TOC NavTreeTile 3,600 + NavTreeHeader 322-690 per scroll | | TOC highlight rebuild | btn-reader / btn-nav area |
| 6 | dead work in PersonalNotesBloc | personal_notes_bloc.dart:311/331/352/375 + state filtered lists | 1 filter per emit, nothing reads them since 0719f3b77 | remove UpdateVisibleLines + filtered fields | tiny time win; tests construct the fields |
| 7 | card actions in notes manager | personal_notes_screen.dart:1663 (_resolveNote loads all notes of the book), _editNote snapshot | | getNote(id) | not measured |
| 8 | after typing in any focused field | caret blink frames on software raster (~7 s CPU / 15 s in the probe) | | generic | btn-idle |
| 9 | O(all books) lookups per note | personal_notes_book_key.dart:216, personal_note_source_link.dart:8 (per card in search results) | | title->books map per Library | btn-search area |
