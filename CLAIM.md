claim fix-7939r
UTC: 2026-12-23T06:46:40Z
worker: 99-U8
instructions: FIX.md + notes/pr23.md section 7939r
wip: wip/fix-7939r (none yet)
next: read notes
heartbeat: 2026-12-23T06:54:03Z
wip: wip/fix-7939r dd62a4e34
done so far:
- rebased PR #7939 branch (9 commits) onto upstream/dev 5d9aabf7e cleanly -> branch fix/edition-hide-empty-sections-7861-r23 (local) / wip/fix-7939r
- new test file test/text_book/view/combined_view/edition_hidden_rows_position_test.dart (chapter 15 hidden; jump, anchor line, goBack, restore, view switch, page shape)
next: run the new test; if fails -> fix in line_scroll_controller (_holds/_edgeOf zero-height rows, readingAnchorFromItems)
env note: needs apt-get install libgtk-3-dev for flutter test (super_native_extensions hook)
