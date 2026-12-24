claim: fix-btn-readerB
worker: 99-U1
started: 2026-12-24T14:20:40Z
what: btn-readerB perf (notes/btn-areas.md section btn-readerB) — reader toolbar + context menu
instructions: WORKER.md + notes/round24.md + notes/btn.md + notes/btn-areas.md (btn-readerB)
wip: wip/fix-btn-readerB (not yet)
done so far: -
next: ledgers + probe scenario for right click menu / submenus

heartbeat: 2026-12-24T14:23:17Z
done so far: worktree on upstream/dev 6e4af49ce (branch perf/readerB-scout, local), scenario integration_test/action_probe/readerb_test.dart (4 actions: right click, report dialog, export dialog, about dialog). Area = 22 files 11,597 lines + lib/book_common (40 files); 165 handler lines in the 22 files.
running: probe normal 1 launch --count-builds → /home/user/ap/rb-try.tsv
next: read results, push scenario+ledger draft to wip/fix-btn-readerB

heartbeat: 2026-12-24T14:34:40Z
wip: wip/fix-btn-readerB (folder btn-readerB/: scenario readerb_test.dart, rb-try.tsv, rb-FILES.tsv ledger draft)
findings so far (normal, real v44, 1 launch x 4 reps, base upstream/dev 6e4af49ce):
- reader right click (menu shown): content 224-281 ms, UI block 40-90 ms, 3,619 widgets incl. 35 ReaderLineBlock (all visible lines). WITH btn-readerA's fix applied locally (perf/reader-click-btn-readerA fd68bff32, exitSelectionMode no-op notify): 1,983 widgets, 0 ReaderLineBlock → covered by btn-readerA, do not fix twice; tell readerA's VERDICT. Remaining ~2,000 widgets = the menu itself; UI block still 41-80 ms normal → next: take apart the menu build (reader_context_menu.dart, dictionary/plugin entries).
- report error dialog: content 261-305 ms, 6,984 widgets; process CPU 11.2 s in 15 s (vs 3.4 s for right click) = 22 frames of the blinking cursor in the dialog, each a full software raster (no GPU). Standard Flutter cursor → record only (no-GPU users pay it). Chain before the dialog (error_report_dialog.dart 950-1111): resolveReportSource (DB) → getBookDetails → refFromIndex(tableOfContents) [btn-toc's pattern 1] → readLibraryVersion (Isolate.run, opens DB) — sequential awaits; time each next.
- export dialog: exportWholeBook (reader_export_actions.dart:70) awaits DivineNamesRepository.spansFor (DB) BEFORE showing the dialog, only to know hasDivineNames → candidate: use state.divineNames when its load completed (check the state has a 'loaded' marker; comment L79 says the background load may not be done).
running: export/about dialogs (scenario fixed: overflow tooltip 'עוד פעולות') → /home/user/ap/rb-try2.tsv
next: weak numbers (probe >= 68c650bb3), the menu build breakdown, the export candidate with a count test; ledgers ACTIONS.tsv for 165 handler lines; FILES: 22 files 11,597 lines + lib/book_common 40 files, none read in full yet.
