claim: fix-btn-toc
time: 2026-12-24T08:25:55Z
worker: 99-U9
plan: btn-toc per notes/btn-toc.md + notes/btn.md + notes/round24.md
instructions: WORKER.md, notes/round24.md, notes/btn.md, notes/btn-toc.md
wip: wip/fix-btn-toc (none yet)
heartbeat: 2026-12-24T08:28:00Z
done so far:
- read notes; worktree /root/wt branch perf/toc-from-reader-btn-toc from upstream/dev 4d8293300
- places found: copy_utils.extractCurrentPath (selected_text_copy:526, reader_paragraph_copy:80 [callers combined_book_screen:2099, simple_text_viewer:3270, daf_selection_actions:709], context_menu_utils:531 = other book), error_report_dialog:1100 (effectiveBook may be state.book), reader_shamor_zachor_actions:146 (error path only), tabs_bloc:1448 (fallback only)
- plan: add optional tableOfContents param to extractCurrentPath / buildParagraphCopyText / copyParagraphToClipboard; pass state.tableOfContents when header book identical to state.book
- downloading v44 seforim-schema7.db.zst parts (release v44-20261218123905) + flutter 3.50.1
next: flutter pub get; harness test on real DB measuring TOC load + equality of extractCurrentPath (state toc vs book toc) on >=200 places
