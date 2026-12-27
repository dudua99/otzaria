claim: fix-8307r
started: 2026-12-27T10:54:35Z
worker: 00-W5
what: maintainer refactor request on PR #8307 — share back/forward/history/more buttons between text and PDF readers (one widget/builder), push to same branch, prbody/8307r-fix
instructions: FIX.md + QUEUE.md line 8307r
wip: wip/fix-8307r a3f892757
done so far:
- shared lib/book_common/view/reader_history_items.dart (readerHistoryItems + ReaderBackButton(.lines) + historyTooltip); text + PDF screens use it; reader_back_button.dart + reading_history_tooltip.dart removed; lib net -4
next: run tests (reader_back_history_menu, reading_navigation_history, small_screens_reader_nav, pdf_page_keys, pdf_location_history) on branch + base pr-8307; analyze; ui_lint; merge-tree vs #8306 #8309; push to fix/pdf-back-history-menu-8234; prbody/8307r-fix
heartbeat: 2026-12-27T11:02:27Z
