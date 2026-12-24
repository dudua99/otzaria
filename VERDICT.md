READY
PARTIAL for the unit btn-readerB: one win implemented; the files marked "no"/"partial" in FILES.tsv are not read and the submenus (rb6) are not measured → continue in a new unit btn-readerB2 from FILES.tsv row 1 (text_book_screen.dart from line 1600) and ACTIONS.tsv row rb6.
Branch: perf/report-dialog-toc-btn-readerB @ c57366b1d (on upstream/dev 50143c7e2). 2 commits: 4131aeba2 test (fails on dev: the helper is missing), c57366b1d the change. lib net +15 (+16/−1), 1 file.
PR title: דיווח על טעות בספר: כתובת השורה מעץ הכותרות שכבר בקורא, בלי לטעון אותו שוב מהמסד
What: the report dialog built "currentRef" from effectiveBook.tableOfContents = a full read of the heading tree, although the open reader holds the same tree (pattern 1 of notes/btn.md; btn-toc left error_report_dialog:1100 in its "next" list). Now the reader's list is used when the report is on the reader's own book (identical TextBook) and the list is not empty; otherwise read as before (commentary/reportBook, PDF without state, empty list = possibly a failed read).

Before/after (real app, v44, probe 6c34de0b1 + local [RBT] prints that are NOT in the branch; 5 launches per side, medians; action "report error dialog big" = מיקרופדיה תלמודית 32,857 headings, right click line 3 → "דווח על טעות בספר" → dialog shown):
| | before | after |
|---|---|---|
| weak content cold | 1,547 ms | 367 ms (−76%) |
| weak content warm | 1,591 ms | 714 ms (−55%) |
| weak max_build | 81 ms | 17 ms |
| normal content cold | 587 ms | 414 ms (−29%) |
| normal content warm | 557 ms | 359 ms (−36%) |
| RSS | 893-898 MB | 894-900 MB |
Note for QA: weak "after" cold samples in 3/5 launches had more frames/CPU in the 15 s window after the dialog (36/47/74 vs 18-23); warm samples equal (23/23 frames, CPU 10,310 vs 11,090). Probably the window now overlaps the tail of the big book's opening work because the dialog comes ~1 s earlier — not proven.
Equality: local instrumented build computed the address of EVERY line from the reader's tree and from loadBookToc and compared: 6 books, 234,296 lines, 0 differences (eq-summary.txt). ספר החינוך line 3 has no consistent source line → no dialog (same as before), not compared.

Candidates looked at (ACTIONS.tsv):
- ACCEPTED report dialog TOC re-read (above).
- right click menu: 3,619 widgets on dev → 1,983 with btn-readerA's fix (fd68bff32, do not fix twice); the rest is the menu itself, build 12-16 ms on weak = within budget → fine.
- report dialog chain parts on weak (בראשית): resolveReportSource 5-190 ms warm, 1.0-2.3 s cold (first worker/repository use in the launch), getBookDetails 1-110, readLibraryVersion 4.5 (cold 92). The spread of the same PK lookup (0.6-103 ms) shows the wall time is frame interleaving, not the queries → no change. getBookDetails also reads the generation it discards (1 indexed query, < 1 ms) → not worth it.
- export dialog: spansFor before the dialog is a cache hit (~0 ms) → rejected (from the previous run).
- about dialog: within budget warm.
- TextBookDisplayPanel rebuilds on every bloc state while open (no buildWhen) → next, not measured.
- print/export re-read the full content: needed while state.content may be partial (notes/btn.md section 10) → no change.
Tests: 19 test files importing error_report_dialog.dart: branch 364/0, base 360/0. analyze/format clean. No conflict with #8079 (touches the same file elsewhere) #8160 #8144 #8120 #8114 #7939.
Files: BODY.md, FILES.tsv, ACTIONS.tsv, readerb_test.dart (scenario), *.tsv raw results, eq-summary.txt, rbt-instrumentation-LOCAL.diff (local timing prints, never for a PR).
