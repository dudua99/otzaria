claim: fix-8307r
started: 2026-12-27T10:54:35Z
worker: 00-W5
what: maintainer refactor request on PR #8307 — share back/forward/history/more buttons between text and PDF readers (one widget/builder), push to same branch, prbody/8307r-fix
instructions: FIX.md + QUEUE.md line 8307r
wip: wip/fix-8307r a3f892757
done so far:
- shared lib/book_common/view/reader_history_items.dart (readerHistoryItems + ReaderBackButton(.lines) + historyTooltip); text + PDF screens use it; reader_back_button.dart + reading_history_tooltip.dart removed; lib net -4
next: running focused tests on branch (log /tmp/tb.log) and base worktree ../base8307 at pr-8307; then BODY/VERDICT, push same branch fix/pdf-back-history-menu-8234 (ff), prbody/8307r-fix
heartbeat: 2026-12-27T11:02:27Z
wip-head: a4fa46bbe (merge-tree vs #8306/#8309 clean)
heartbeat: 2026-12-27T11:27:09Z (loop)
heartbeat: 2026-12-27T11:42:11Z (loop)
heartbeat: 2026-12-27T11:57:14Z (loop)
done: prbody/8307r-fix e226dd9 (branch fix/pdf-back-history-menu-8234 @ baf0d58a2) 2026-12-27T12:12:08Z
