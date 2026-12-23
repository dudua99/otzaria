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
heartbeat: 2026-12-23T07:03:18Z
wip: wip/fix-7939r ff8d6ebcf
result branch (code): fix/edition-hide-empty-sections-7861-r23 @ 930eb37bd
done so far:
- new test file: 22 tests; on rebased PR head e2f0389e2: 3 pass / 19 fail; with fix: 22 pass
- found 2 causes: (1) _landed/_holds treats zero-height hidden item as resting on anchor line (#7995/#8031) (2) continuous layout breaks only by TOC; tocWithoutLines removed hidden headers -> hidden section merged into previous paragraph and SHOWN
- fix commit: line_scroll_controller _paintedPositionOf; reading_layout readingBreakLines(hiddenLines); bloc _loadInitialItemRange passes hidden
running: /tmp/runsuite.sh (test/text_book + importers of touched files, 394 files) on branch -> then base worktree ../base7939 @ e2f0389e2
next: base suite, analyze/format/ui_lint, merge-tree vs open PRs, write prbody/7939r-fix (VERDICT+REPLY+BODY)
heartbeat: 2026-12-23T07:18:21Z (loop)
heartbeat: 2026-12-23T07:33:24Z (loop)
heartbeat: 2026-12-23T07:48:27Z (loop)
heartbeat: 2026-12-23T08:03:30Z (loop)
done: prbody/7939r-fix 00948f7c2 (code: fix/edition-hide-empty-sections-7861-r23 @ 930eb37bd, shots qa-shots/7939r-real @ 982c6055b) 2026-12-23T08:15:37Z
