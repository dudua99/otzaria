claim: fix-7927
started: 2026-12-21T11:36:13Z
worker: 99-U8
instructions: FIX.md + notes/7927.md + notes/in/7927.md
next: read notes, failing test
progress 2026-12-21T11:42:59Z: root cause in code: computeRareCommentators (commentator_group_builder.dart) hides commentators with <10 links in books >100 lines; panel (commentators_selection_panel.dart build) shows header+chips, no message when all visible filtered out. Probing real v44 DB at /tmp/lib44/seforim.db (release v44-20261218123905).
next: probe test test/probe7927, then failing widget test + fix (empty state when list empty for any reason)
