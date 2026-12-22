# impl22 — approved leftovers, one PR each (22.12)
Common: Hebrew RTL app; no new settings; lean code; regression/behaviour tests; REAL before/after shots for visible changes; FIX.md flow; no PR (the coordinator opens after an independent QA). Check first that upstream/dev has not changed it and that nobody has an open PR.

## 4453p — "סימניות בספר זה" tab also in PDF books (issue #4453, item 2)
Text books got it in PR #6316 (merged 20.12). In lib/pdf_book/view/pdf_book_screen.dart `_buildLeftPaneContent` add the same first tab with BookmarkView(bookFilter: ...), shown only when the book has bookmarks, exactly like text_book_screen.dart. The tab count is fixed at 3 and indexes 0/1/2 are hard coded (1 = search): replace them by a computed index. Cover: adding / deleting the last bookmark while the pane is open, jump to the right page, opening from a search result.

## 7976c — report on a wrong link without knowing the right target (issue #7976, item 3)
Exists on dev (#4614): report on link target, saved offline. Today a correct target is mandatory. Add a choice: "זה לא קישור" / "קישור לא נכון" / the right target; target required only for the third. Files: lib/text_book/view/error_report_dialog.dart, lib/settings/panels/error_reports_panel.dart, lib/models/link_target_report.dart. Check in the report contract package whether a report without a target is accepted. If the server must change: NOT READY + exactly what is needed.

## 7372a — report a MISSING link (issue #7372; Y-PLONI 16.12: "כן, נכון, צריך לתת אפשרות דיווח שכזו")
In the "דווח על שגיאה" context menu add "קישור חסר כאן", enabled on selected text; send book, line, selected text and an optional target, to Otzaria only. Files: lib/book_common/utils/reader_context_menu.dart, lib/text_book/view/error_report_dialog.dart, packages/otzaria_report_contract. Same dialog as 7976c → take only after 7976c has a result, build on its branch if needed. Server unknown type = state it clearly in VERDICT.
