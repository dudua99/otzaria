2026-12-22T18:02:08Z claimed (U8 99-U8): fix 8022t per FIX.md + notes
instructions: WORKER.md + FIX.md + notes/DIG22.md + notes/8022t.md
wip: wip/fix-8022t (none yet)
next: read notes
2026-12-22T18:03:23Z heartbeat: base feat/book-bookmark-last-position-7985 @ a0e4f5b79, worktree /root/wt branch feat/book-bookmark-last-position-7985-tests. plan: new test/bookmarks/book_bookmark_menu_guard_test.dart (source scan of addBookBookmark callers, real bloc addBookmark => followsLastPosition false, general BookmarkView has no book-bookmark button) + label guard in the existing real-menu tests (combined_view_context_menu, simple_text_viewer_menu_entries, pdf_context_menu_pin, daf_selection_actions). next: write tests
2026-12-22T18:07:27Z heartbeat: tests written (uncommitted) in /root/wt; running first flutter test (native assets rust build ~10min). next: commit tests to wip/fix-8022t
2026-12-22T18:12:25Z heartbeat: tests commit 3c205aafe pushed (wip/fix-8022t + feat/book-bookmark-last-position-7985-tests); 77/77 in 6 files; mutation checks done (menu entry -> 16 fail incl. 5 #8022 + scan; general-screen tooltip -> 1 fail). running test/bookmarks + 4 menu test dirs branch vs base a0e4f5b79. next: ui_lint, prbody
2026-12-22T18:21:56Z done: prbody/8022t-fix f4259a91bf
