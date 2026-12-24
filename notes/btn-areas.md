# btn-areas — the units. Common rules: notes/btn.md. Tool: `git show origin/prbody/btn-harness-fix:VERDICT.md`

Together the units cover every directory of lib/. A file that belongs to no unit → tell the coordinator in VERDICT.md. Counts = handlers found by grep on dev 4d8293300.

## btn-idle — nothing is pressed (does not wait for the tool; use /proc and the VM timeline)
Everything that runs WITHOUT a click: launch → 60 s after launch, open on a text book for 10 minutes, hidden/minimised, second window open, commentary panel open, search tab open, after closing all tabs.
- List every start point: `Timer(.periodic)` (list with grep: startup_timeline stall watch, memory_trend, session_context_snapshot, developer_diagnostics, attached_library_registry, find_ref isolates, plugin_runtime_dispatcher, report_queue_flush, the 5-minute update/monitor at main.dart:1060, rtl_text_field caret blink …), deferred warm-ups (`_runDeferredBookOrderWarmUp` main.dart, webview_environment_holder, pdfium_preload, reference_books_cache, text_book_bloc background loading, app_fonts, acronyms/generation/books caches), update checks (app, library, plugins, dictionary, vectors), background DB sync, file watchers, animations, isolates that stay alive and their RSS.
- For each: when it starts, how often, CPU ms on `weak`, memory, disk/network, who needs the result, what happens if it waits until needed. Table sorted by CPU ms in the first 60 s and per hour.
- Fix the worst (up to 3): remove, wait for the need, stop while hidden, one timer instead of several, slower while idle. Nothing the user sees may become slower: measure the first click that uses the thing before and after.

## btn-launch — lib/main.dart, lib/navigation (58), lib/core/windowing, lib/app_scope, lib/theme, lib/tour, lib/work_status
Launch to first usable screen, navigation rail buttons, window buttons, full screen, second window, tab detach, exit, tray, work-status button, tour. p24-startup already found that the launch chain itself has no cheap win: concentrate on the buttons.

## btn-tabs — lib/tabs, lib/workspaces, lib/navigation/view/reading_tab_strip.dart, lib/shortcuts (all shortcuts of the app: a row per shortcut)
New tab, switch (click, Ctrl+Tab), close, close others, reopen closed, reorder, split/side by side, restore after launch, workspace switch, tab search. With 3, 15 and 40 tabs.

## btn-reader — lib/text_book/view (toolbar, context menu, reader), lib/text_display, lib/book_common, lib/book_protection, lib/divine_names
Every toolbar button, every row of the context menu, font size, nikud/teamim/punctuation switches, line spacing, copy (all kinds), report an error, full width, page up/down, scroll wheel, scroll bar drag, first screen of a long book. Real books: a Gemara tractate, Chumash with teamim, Shulchan Aruch, a 20,000-line book.

## btn-nav — table of contents, alternative contents, in-book search, jump to page/daf/line, next/previous chapter, back/forward, `companion`, parallel page
lib/text_book/view/toc*, alt toc, section_search_utils, reading position.

## btn-comm — commentary: lib/widgets/commentary, lib/services/commentary_service.dart, target_line_links_service.dart, commentators_tab_screen.dart, commentators selection, links list, page shape (lib/text_book/view/page_shape, lib/tzurat_hadaf (20))
Open panel, choose/remove a commentator, "all commentators", filter, search inside, open in a tab, hover preview, change of line while the panel is open, link anchors, page-shape view and its buttons.

## btn-library — lib/library (71), lib/empty_library, lib/external_catalog, lib/attached_libraries (26), lib/user_content_import, lib/book_aliases, lib/library_update (UI)
Open the library, category in/out, breadcrumb, filter typing, view kind, book preview, hidden books, personal books, import, catalogues, update window. ‼ #8046 (a big rewrite of the browser) is open: measure on dev, change only outside its hunks.

## btn-search — lib/search (103), lib/search_feedback, lib/indexing (UI and scheduling)
Open the screen, typing (each key), submit, first results, next page, scroll of results, facets, book tree filter, order, every option and every mode, result preview, open a result, history of searches, regex. Cold (index not open) and warm. App side here; engine side → PATCH for SeforimSearchEngine only if it is not an item of #8018.

## btn-findref — lib/find_ref (19), quick open, lib/history, lib/bookmarks (12)
Open the dialog, every key, arrows, Enter, tabs of the dialog, history and bookmarks windows and every button there. p24-findref already found no win in the book-name query itself. ‼ open PRs: #8014 #8068 #8106 #8125 #8046 #7911.

## btn-smart — lib/semantic_search (28)
Smart search: the switch, the first query (model load + vectors open), next queries, filters, highlights, open a result, similar passages, downloads window, moving between modes. CPU and RAM on `weak` of one query and of keeping the model loaded; when is it released. Engine side: SeforimSemanticSearch (the next engine) — PATCH there.

## btn-settings1 — lib/settings first half: tabs/ (all tabs), panels, view, search inside the settings
## btn-settings2 — lib/settings second half: dialogs, engine, services (backup, export, reset), shortcuts editor, widgets, l10n, lib/update, lib/android_update, lib/reports, lib/app_report (34)
332 handlers. Opening the settings, moving between tabs, search in settings, every switch (what is rebuilt behind the window, how many writes), dialogs, backup/restore.

## btn-tools1 — lib/tools/calendar (96), lib/tools/view (33), lib/tools/measurement_converter, gematria
## btn-tools2 — lib/tools/tikkun_korim (43), shamor_zachor (32), aramaic_dictionary (17), biographies (13), dictionary, acronyms_dictionary
Launcher panel, opening each tool cold and warm, typing in each search field, month/day change, location change, zmanim.

## btn-notes — lib/personal_notes (90), lib/printing (33), export and share, lib/core/share
Add/edit/delete a note, notes panel, search in notes, print dialog and its preview, export to Word/PDF, copy with source.

## btn-pdfui — lib/pdf_book (70): ledgers and measurements of every button for all of it; changes only in the app's own code around the engine
Toolbar, thumbnails, outline, zoom, search in PDF, text/PDF switch, commentary beside a PDF. No engine, no render, nothing that is an item of #5538. If everything interesting is there: SCOUT DONE with the table for palmoni5.

## btn-plugins — lib/plugins (44 in the app UI), the store window, opening a plugin (WebView), permissions, plugin windows, the bridge calls that readers wait for
Opening a plugin cold and warm; how many WebViews stay alive and what they cost at idle on `weak`; store list. No split of plugin_bridge_adapter.dart.

## btn-widgets — lib/widgets (197) without commentary, lib/core/ui_snack, dialogs, lib/utils, lib/data/cache, lib/models
Shared controls: menus, dialogs, search fields, lists, trees, tooltips, tab bars. A saving here counts in every screen: measure through 3 real screens that use the control.

## btn-readerA — the reader itself, continues btn-reader (24.12)
Start from the ledgers in prbody/btn-reader-fix (FILES.tsv: only 5 of 122 files were read; ACTIONS.tsv: 354 handlers found, 4 measured). Yours: lib/text_book/view/combined_view, reader_line, selection, reading_viewport, widgets, strategies, splited_view, text_book_screen.dart (the build and the gestures), lib/divine_names, lib/text_display (render side), lib/book_common/selection and range_edit.
Measure: scroll wheel, page up/down, scroll bar drag (also in a 20,000-line book), line click, text selection by drag, copy, font/line spacing/nikud/teamim/punctuation switches, full width, continuous mode, first screen of a long book. Not yours: the rebuild after open (btn-reader2), page shape and commentary (btn-comm), headings reload (btn-toc, done).

## btn-readerB — everything around the text, continues btn-reader (24.12)
Same ledgers. Yours: the toolbar and the context menu of the reader (text_book_screen.dart from 1600, lib/book_common/utils/*menu*, reader_context_menu.dart), error_report_dialog.dart, text_book_export_dialog.dart, reader_export_actions, reader_print_actions, reader_shamor_zachor_actions, text_correction_editor.dart, sibling_commentaries_menu.dart, split_book_next_part_button.dart, book_source_dialog.dart, parallel_editions_action.dart, lib/book_protection, lib/text_display/view (bar button and profile editor: 41 handlers), the rest of lib/book_common.
Measure every one: right click → menu shown; each submenu with a DB read behind it (commentators, links, parallel editions, sibling commentaries); open report/export/print/correction dialog; the profile editor's switches.

### btn-readerA — HANDOVER 24.12 14:45 (the run was stopped by the 5-hour usage limit; its container is gone, only what is pushed exists)
Done, do not repeat: perf/reader-click-btn-readerA @ fd68bff32 (test e7a37a7de fails on dev): `exitSelectionMode()` notified on every click although nothing was selected, so every
mouse click on a line rebuilt all visible lines. Real app, normal: line click 3,215 -> 1,605 widgets; SmartTextWidget 50 -> 1 in the widget test. 707 related tests pass.
wip/fix-btn-readerA @ 00e6d84 has the scenario, after-normal and ledger drafts. Other numbers (normal, 1 launch): wheel 300 px 3,771 widgets / 7 frames; select drag 108; font bigger 2,302;
nikud 2,176. The 300 ms of a line click is EnhancedGestureDetector's multi-tap timer: leave it, record only.
Left: before-normal 5 launches, weak both sides (probe >= 68c650bb3), all listeners of TextSelectionManager (does one rely on the empty notification to clear something else?),
full test/text_book, FILES/ACTIONS, prbody/btn-readerA-fix. What is not reached → write it down, a new unit continues.

## Added 25.12 00:15 for btn-settings1 (found by btn-settings2)
The settings tabs rebuild whole on ANY settings change: `BlocBuilder<SettingsBloc, SettingsState>` without buildWhen at design_settings_tab.dart:172, text_settings_tab.dart:259, system_settings_tab.dart:621, panels/library_settings_panel.dart:151, panels/tools_management_panel.dart:288 (shortcuts_settings_tab.dart:709 has buildWhen). Count the widgets of one switch and measure weak. Only if it is over the budget (or the change is very small and proven): every field a tab shows must still arrive, also one changed from another window or tab.
