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
heartbeat: 2026-12-24T08:38:31Z
- branch /root/wt perf/toc-from-reader-btn-toc: extractCurrentPath(tableOfContents:) + callers (selected_text_copy, reader_paragraph_copy, combined_book_screen, simple_text_viewer, daf_selection_actions); tests updated + 2 new count tests; error_report change dropped (no cheap count test)
- harness test/zz_local/btn_toc_bench_test.dart (env OTZARIA_BENCH_DB, LD_LIBRARY_PATH with libzstd symlinked as libzstandard_linux_plugin.so): 480 places/60 books diffs=0; TOC reached 9/240 full-book, 42/240 preview window; מיקרופדיה copy 212->52ms (1 core 200->55)
next: TOC-load timings per size, commits (test first), base vs branch test counts, merge-tree vs open PRs, prbody
heartbeat: 2026-12-24T08:49:56Z
- wip: wip/fix-btn-toc d02e9fe2b6 (3 commits: tests, format, fix). base related tests 1390 pass; branch rerun running (115 files). analyze clean, format clean, ui_lint exit 0, merge-tree: no new conflicts (#7669 #8144 #8120 #8114 #7939 #6319 #3036 #8160 #8079)
next: write prbody/btn-toc-fix (BODY, VERDICT, ACTIONS.tsv, harness file), push branch perf/toc-from-reader-btn-toc
done: prbody/btn-toc-fix 1e5ba823f4 (branch perf/toc-from-reader-btn-toc d02e9fe2b6) 2026-12-24T08:55:28Z
