claim: qa-words8632
worker: 00-G
start: 2026-12-31T20:59:03Z
what: independent QA of wip/leaf-words-8632 @ 0b8dce7d86 per QA.md + notes/dec31.md section words8632
instructions: QA.md + notes/dec31.md#words8632
next: setup flutter, run tests branch vs dev
update: 2026-12-31T21:03:36Z
done so far: flutter 3.50.1 /home/user/flutter; branch merge-tree vs dev b4d907044 clean; code read (hasDafPages per pager, registry notify)
running: related tests branch vs base: flutter test -j 1 test/tzurat_hadaf test/design_system/responsive/fixed_page_reader_responsive_test.dart test/plugins/bridge/plugin_bridge_reader_fixed_page_test.dart test/plugins/bridge/plugin_bridge_reader_print_range_test.dart test/text_book/view/text_book_screen_actions_test.dart test/text_book/view/text_book_toolbar_overflow_test.dart 
next: fail-on-base of the new tests, analyze/format/ui_lint, scenario checks (split tab, view switch), shot qa-shots/8632-words
heartbeat: 2026-12-31T21:10:05Z
done so far: code read; library v45 downloaded+sha ok (unpacking to ~/.local/share/otzaria/books); WPE SDK setup running; shot harness written (/root/work/shots_8632_test.dart, local)
running: related tests branch then base (log /home/user/branch_tests.log)
