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
interrupted: 2026-12-24T22:46:36Z run time limit of this worker (3 h), handing off; take over immediately
wip: wip/fix-btn-notes c4e9781
done so far:
- FILES.tsv skeleton (89 files incl. text_book export dialog/actions/utils), only personal_notes_screen.dart partly read; HANDLERS.tsv = 163 handler lines by grep (66 onPressed, 36 onChanged, 22 onTap, 16 onSelected, 16 SingleActivator, 3 CallbackShortcuts, 3 onSubmitted, 1 onSelectionChanged)
- probe notes_test.dart (in wip; copy to integration_test/action_probe/ of an app checkout of perf/action-probe-btn): 'notes manager open' normal content 217-326 ms block 27-46; weak content 285-604 ms, block 71-307 ms (over budget) -> ACTIONS.tsv N1
- lead: personal_notes_screen.dart:143 didChangeDependencies drops _notesTree; _buildNotesTree:1033 recomputes personalNotesCategoryCounts over the whole library tree on each rebuild of the tree
- 'print dialog open': find.byTooltip('הדפסה') found nothing on the reader (overflow menu?) -> fix the finder
- env notes: setup_linux_probe_env.sh ~10 min; Flutter 3.50.1 needed (3.47.9 too old: SDK >=3.14); library cache: put seforim.db + lexical-v2.db into ~/.cache/otzaria-real-library/v44-20261218123905/books and echo db > READY; disk allowance is small: delete rust target dirs you do not need
next: take N1 apart (time catalog()/query() vs category counts vs first frame, weak), read every file of FILES.tsv, ACTIONS.tsv rows for all 163 handlers, scenario actions: add/edit/delete note, notes tab in the reader (PersonalNotesSidebar, tabbed_commentary_panel.dart:285), notes search typing (notes_search_header.dart), export dialog, print preview

takeover: 2026-12-25T07:39:23Z from a65ba4c (worker 00-D)
heartbeat: 2026-12-25T07:41:12Z (00-D) env: apt-get update + setup_linux_probe_env.sh running (logs /home/user/w/logs), fetch_real_library.sh --with-index running; app worktree perf/notes-btn-notes from upstream/dev 5d1510840; Flutter 3.50.1 at /home/user/sdk/flutter
next: measure N1 parts (catalog/query vs category counts vs tree build), read files into FILES.tsv
heartbeat: 2026-12-25T07:53:12Z (00-D)
wip: wip/fix-btn-notes 952c473
done so far (00-D):
- all 89 files read by 3 reviewers, ledgers in wip agent/g1.tsv, agent/g3.tsv, agent/g2-summary.md
- notes_test.dart seeds 304 general notes on 152 real books + 60 located notes in בראשית; actions: notes manager open, notes search typing, notes pane scroll, print dialog open
- normal x3: notes manager open content 274-480 ms, ui_block 59-63, 12,323 widgets built; notes search typing content ~390 ms (150 ms debounce incl.), 7,891 widgets per keystroke
- found: PersonalNotesBloc computes filteredLocated/MissingNotes on every emit but nothing in lib reads them (UpdateVisibleLines never dispatched)
running: /home/user/w/run2.sh (normal: notes pane scroll + print dialog open; then weak x3 all actions)
next: weak numbers, take apart the over-budget ones, pick 1-2 wins
heartbeat: 2026-12-25T08:10:43Z (00-D)
- normal x3 (b3): manager open content 266 warm/461 cold, typing 394 (incl 150 debounce), pane scroll 145, print dialog open 1,052-1,178 ms to first preview page
- weak x3 (b2): manager open 300/535, typing 416-482, pane scroll 170-174; max_build weak manager open 42-65 ms
- local timers: notes tree 1.5 ms, catalog 8-17 ms, query 8-20 ms (off UI) -> manager open is frames, not data
- LEAD (print dialog open): _loadProtection -> _refreshPreview restarts the preview; cache key has identityHashCode(_commentatorProtection) -> second full production even when protection is none. Verifying with local logs (b4 run).
next: confirm double production, then fix in printing_screen.dart (range/limits-based refresh + content key), count test
heartbeat: 2026-12-25T08:31:39Z (00-D)
- WIN implemented: perf/print-open-once-btn-notes @ 3369b55f2 (from dev 5d1510840; commit 1 test e138b98dd fails on dev 2 vs 1, commit 2 fix). Conflicts with our #8140 in _baseCacheKey (adjacent line) -> same 2 commits on top of #8140: perf/print-open-once-btn-notes-on8140 @ 13ca4af8f
- root cause a91d7f13b: _loadProtection always _refreshPreview + key had identityHashCode(_commentatorProtection)
next: after-measurement (print dialog open, 5 launches normal + weak, before vs after), related printing tests branch vs base, write prbody
heartbeat: 2026-12-25T08:37:17Z (00-D)
- after-fix print dialog open normal x5: content 943-1,229 ms = same as before (977-1,178): in the real app protection is ready before the first render (gen=0), the first render waits on _divineNamesReady anyway -> the 250 ms refresh is hidden; the fix only saves a 2nd production when protection is late (test proves). Not a measured win yet.
- running: run6 timing of the print open path (divine names, book notes, blocks, fonts, isolate layout, preview load) with local prints
heartbeat: 2026-12-25T08:44:26Z (00-D)
- timeline (normal, print open בראשית 1,584 lines, 20,664 links): initState 0 -> divineNames +6 -> protection +21 (gen=0) -> render +75 -> (dev) refresh timer -> render +329 -> blocks +348 -> fonts +373 -> base PDF +802 -> preview loaded +996 ms
- the first fix still refreshed: guard read _renderGeneration after await _applyCurrentRange (render had started meanwhile). Fixed: f23867b62 (+ test b8131bca5 fails on 3369b55f2 and dev).
- branches: perf/print-open-once-btn-notes @ f23867b62 (dev 5d1510840), perf/print-open-once-btn-notes-on8140 @ f2fdbd876
- running run7: after x5 normal+weak, then before (dev printing_screen) x5 normal+weak -> /home/user/w/m/{a7,b7}-{normal,weak}.tsv
next: compare, related tests branch vs base (test/printing), prbody

done: prbody/btn-notes-fix 38f6cc3 (READY perf/print-open-once-btn-notes @ f23867b62; on #8140: perf/print-open-once-btn-notes-on8140 @ f2fdbd876) 2026-12-25T09:13:45Z worker 00-D
