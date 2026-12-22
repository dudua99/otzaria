2026-12-22T16:26:42Z claimed: fix 4453p per FIX.md + notes/impl22.md + notes/in/4453.md -> prbody/4453p-fix
worker: 99-U1
instructions: WORKER.md + FIX.md + notes/impl22.md + notes/in/4453.md
wip: wip/fix-4453p (none yet)
next: read notes
heartbeat: 2026-12-22T16:27:41Z
findings: text books got the tab in 9fc4b15df/0f0f3bf8c (#6316): leadingTab + BookmarkView(bookFilter, onOpened, useNavigationSearch) + _navTabIndex/_searchTabIndex. PDF: lib/pdf_book/view/pdf_book_screen.dart _buildLeftPaneContent (~5116), TabController length 3 at ~755, hard-coded 1 (search) at 466/472/879, 0 at 877, 2 at 5220. TabsBloc already navigates a reused PdfBookTab to the bookmark page (_propagateNavigationToExistingTab).
next: implement same pattern in PDF screen; widget test test/pdf_book/pdf_bookmarks_navigation_test.dart (harness like pdf_restored_search_pane_test + BookmarkBloc like text_book_bookmarks_navigation_test)
heartbeat: 2026-12-22T16:32:14Z
done so far: wip/fix-4453p accc0ca73 (test, 3/4 fail on dev) + c8acbfaab (fix) pushed. Related suites running (/root/s3_*.log, list = tests importing pdf_book_screen/bookmark_screen). Real shots: separate agent in worktree /root/shots_wt -> qa-shots/4453p-real + prbody/4453p-shots.
next: suite counts, ui_lint, push branch fix/pdf-bookmarks-tab-4453, prbody/4453p-fix
heartbeat: 2026-12-22T16:56:39Z suites still running
done: prbody/4453p-fix (READY) branch fix/pdf-bookmarks-tab-4453 @ c8acbfaab 2026-12-22T16:57:13Z
