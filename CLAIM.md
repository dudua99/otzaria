time: 2026-12-24T22:36:01Z
worker: 99-U7
claim: fix-btn-notes
instructions: WORKER.md + notes/round24.md + notes/btn.md + notes/btn-areas.md section btn-notes
heartbeat: 2026-12-24T22:37:26Z
wip: wip/fix-btn-notes a8c5afb (orphan: FILES.tsv skeleton 89 files ~24k lines read=no, HANDLERS.tsv 163 handler lines by grep, notes_test.dart probe scenario)
done so far:
- area = lib/personal_notes (55 files, 15,327 lines), lib/printing (29 files, 8,405), lib/core/share (2, 71) + text_book export dialog/actions/utils; handlers mostly in personal_notes_screen.dart (36), personal_note_editor.dart (32), printing_screen.dart (28), printing_widgets.dart (15)
- entry points: notes manager = Tools tile 'הערות אישיות' (tool_page_factory.dart:37 builtin.notes); notes tab in the reader = PersonalNotesSidebar (tabbed_commentary_panel.dart:285); print = tooltip 'הדפסה' (text_book_screen.dart:1886) -> PrintingScreen
- running: probe of notes_test.dart (notes manager open, print dialog open), normal + weak, 3 runs, app perf/action-probe-btn f1509e686
next: read every file (FILES.tsv read=yes), turn HANDLERS into ACTIONS.tsv rows, add scenario actions: add/edit/delete note, notes panel tab, notes search typing, export dialog, print preview page change
