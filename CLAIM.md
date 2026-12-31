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
heartbeat: 2026-12-31T21:22:28Z
done so far: branch 827/8/0 (base dev 829/8/0; diff = 2 new tests on branch, 4 dev-only tests newer than branch base); mutations (_stepsByPage=false, registry removed) fail the new overflow test; analyze 0, format 0, ui_lint 0 new; merge-tree dev clean; open PRs: only #8510 conflicts, already from #8661 itself; BEFORE shot done (dev: tooltip "הדף הבא")
running: AFTER real-app run (/root/work/run_phase.sh after), tests on branch+dev merge
next: push qa-shots/8632-words, BODY/VERDICT -> prbody/words8632-qa
heartbeat: 2026-12-31T21:29:45Z
done so far: shots pushed qa-shots/8632-words @ 1129d5ace (before "הדף הבא", after "העמוד הבא"); fix commit 52d1e40f0 on wip/leaf-words-8632 (test uses cover instead of pairs, which #8577/#8606 remove; fails without the step fix); branch+dev merged 831/8/0 vs dev 829/8/0
running: related set on #8606+branch merge, then on branch head
next: BODY/VERDICT -> prbody/words8632-qa
done: prbody/words8632-qa c329cb432 (branch wip/leaf-words-8632 @ 52d1e40f0, shots qa-shots/8632-words @ 1129d5ace) 2026-12-31T21:37:50Z
