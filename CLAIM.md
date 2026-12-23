claim fix-8022u
time: 2026-12-23T06:46:19Z
worker: 99-U1
will do: notes/pr23.md section 8022u (rebase PR #8022 incl. tests commit on dev, followsLastPosition before onOpenPosition route of #8076, new test)
instructions: FIX.md + notes/pr23.md section 8022u
wip: wip/fix-8022u (not yet)
next: rebase
---
2026-12-23T06:55:30Z progress
wip: wip/fix-8022u f8a103590
done so far:
- rebased f12b78f6e+a0e4f5b79+3c205aafe on dev 5d9aabf7e (branch feat/book-bookmark-last-position-7985-r23); one conflict in bookmark_screen._openBook resolved: followsLastPosition checked BEFORE onOpenPosition
- new test in test/pdf_book/pdf_bookmarks_navigation_test.dart (fails with reversed order: page 1 instead of 3; passes now). 10/10 in that file pass.
next: run related suites on branch + base, analyze/format/ui_lint, range-diff, write prbody/8022u-fix (VERDICT+REPLY+BODY)
env note: native assets need apt libgtk-3-dev
done: prbody/8022u-fix 346d293ed (branch feat/book-bookmark-last-position-7985-r23 @ fb881c79e) 2026-12-23T07:06:00Z
