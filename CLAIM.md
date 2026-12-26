claim: qa-8234 by worker 00-W1 at 2026-12-26T22:53:50Z
instructions: QA.md + QUEUE 8234 qa row + prbody/8234-fix
wip: wip/qa-8234 (not yet)
done so far: nothing
next: env setup, QA of fix/pdf-back-history-menu-8234 @ 3ebc81bc2

heartbeat: 2026-12-26T23:00:45Z
done so far:
- diff reviewed; text book ReaderBackButton has the same split button + foldable forward (text_book_screen.dart ~1246), so the wider threshold matches the text reader.
- "arrow only when it fits": AppTopBarFoldingRow lays out items with unbounded width (app_top_bar_overflow.dart:358), so a LayoutBuilder cannot decide; would need a new narrow-variant capability in the shared folding row -> not done, decision kept in BODY.
- flutter 3.50.1 in /opt/flutter, libgtk-3-dev installed (native assets need it)
next: run test/pdf_book/pdf_page_keys_test.dart on branch + on dev worktree /home/user/base, related tests, analyze/format, merge-tree, write prbody/8234-qa
