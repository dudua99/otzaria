claim: fix-r24-dup
time: 2026-12-24T06:04:36Z
worker: 99-U8
instructions: WORKER.md + QA.md + notes/round24.md + FIX.md + notes/r24-dup.md
plan: r24-dup refactor (logic written twice)
progress 2026-12-24T06:05:34Z: scouting duplicated logic (nikud/gershayim normalizers, gematria parsers, text vs pdf bookmark/history titles). branch refactor/dup-r24-dup from upstream/dev 136465554 (local only yet).
next: pick 1-2 candidates with a diverging input, failing test, unify.
progress 2026-12-24T06:15:02Z: wip: wip/fix-r24-dup 32d87f0bc. candidate chosen: text bookmark title built 3x (bookmark_from_tab _lineRef vs section_bookmark.dart + commentators_tab_screen _addBookmark); #1390/#2480 fixes went only into _lineRef. failing test in test/bookmarks/utils/bookmark_explicit_commentators_test.dart (fails on dev, passes on branch).
next: related tests branch vs base (test/bookmarks test/history test/text_book/view/commentators*), analyze, ui_lint, merge-tree vs open PRs, prbody.
note: needs apt libgtk-3-dev for native assets in flutter test.
progress 2026-12-24T06:54:26Z: final branch refactor/bookmark-line-ref-r24-dup de235e437 pushed (test 7591096fd fails on dev, passes on branch). base suite (bookmarks+history+22 related files): 607 pass, 1 skip. analyze whole project clean, ui_lint exit 0, merge-tree vs 48 open PRs: no new conflicts.
running: flutter test -j 1 $(grep -rlE "bookmark_from_tab|section_bookmark|commentators_tab_screen|bookmarkFromReadingTab|addTextSectionBookmark" test) test/bookmarks test/history on branch.
next: write prbody/r24-dup-fix.
done: prbody/r24-dup-fix 5cea7d936 (branch refactor/bookmark-line-ref-r24-dup de235e437) 2026-12-24T07:02:15Z
