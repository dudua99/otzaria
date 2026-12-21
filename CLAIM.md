claim: fix-7927
started: 2026-12-21T11:36:13Z
worker: 99-U8
instructions: FIX.md + notes/7927.md + notes/in/7927.md
next: read notes, failing test
progress 2026-12-21T11:42:59Z: root cause in code: computeRareCommentators (commentator_group_builder.dart) hides commentators with <10 links in books >100 lines; panel (commentators_selection_panel.dart build) shows header+chips, no message when all visible filtered out. Probing real v44 DB at /tmp/lib44/seforim.db (release v44-20261218123905).
next: probe test test/probe7927, then failing widget test + fix (empty state when list empty for any reason)
progress 2026-12-21T11:57:18Z: fix on wip/fix-7927 @ 301bd5d3f (test eb0181e88 fails 3/4 on dev, passes 4/4 on fix). Real v44 probe: 5777 rare={רש"י על יבמות, תוספות על יבמות} (1 link each), 5795 rare={רש"י על קידושין}. running: flutter test -j 1 test/widgets/lists test/text_book/view test/pdf_book test/book_common/view on /tmp/w7881 (branch) and /tmp/b7927 (base)
next: counts, analyze/format/ui_lint, merge-tree, shots, prbody
heartbeat 2026-12-21T12:11:32Z: suites still running (branch +2723 -0 so far; base -3 = the new test)
heartbeat 2026-12-21T12:37:42Z: lists+text_book/view: branch 2872/0, base 2869/-3(new test). rerunning pdf_book+book_common/view (/tmp/br7927b.log, /tmp/base7927b.log)
done: prbody/7927-fix 2847d05 (READY, branch fix/commentators-panel-empty-message-7927 @ 301bd5d3f)
