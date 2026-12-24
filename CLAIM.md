claim: fix-btn-reader2
time: 2026-12-24T10:23:46Z
worker: 99-U9
instructions: WORKER.md + notes/btn-reader2.md + notes/btn.md + notes/round24.md
plan: reader late passes — narrow the item-cache invalidation in combined_book_screen.dart (branch perf/reader-late-passes-btn-reader2)

heartbeat: 2026-12-24T10:33:34Z
wip: wip/fix-btn-reader2 1065166f3
done so far:
- count test test/text_book/view/combined_view/late_state_item_rebuild_test.dart: dev 539 line builds (11 passes x 49), fix 246
- fix in combined_book_screen.dart buildOuterList: menu-only fields neutral (menu reads live bloc state), divineNames/shownCommentators per line, activeCommentators -> selected items only
next: related suites branch vs base, analyze/format/ui_lint, merge-tree vs open PRs, prbody
