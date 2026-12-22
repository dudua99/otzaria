claim fix-7985
2026-12-22T04:58:40Z worker 99-U1: fix per FIX.md + notes/7985.md -> prbody/7985-fix
instructions: FIX.md + notes/7985.md
wip: wip/fix-7985 (none yet)
next: read notes, recheck, reproduce
2026-12-22T05:07:21Z progress:
wip: wip/fix-7985 a0e4f5b79
done so far: test f12b78f6e (9 tests, pass on branch) + feature a0e4f5b79 on upstream/dev f25feaa3b (Bookmark.followsLastPosition, BookmarkBloc.addBookBookmark, open via bookOpenCoordinatorOf().openBook(book,null,''), add button in 'סימניות בספר זה' + empty state)
next: fail-on-base, suites test/bookmarks test/history test/utils/navigation branch vs base, analyze/format/ui_lint, merge-tree, shots, prbody
env: apt libgtk-3-dev needed for super_native_extensions; unset RUST_BACKTRACE
2026-12-22T05:26:06Z done: prbody/7985-fix 1f21a4f (branch feat/book-bookmark-last-position-7985 @ a0e4f5b79, READY, REAL SHOTS NEEDED)
