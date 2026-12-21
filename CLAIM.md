claim fix-7847
worker: 99-U7
claimed: 2026-12-21T08:09:18Z
instructions: FIX.md + notes/7847.md + notes/in/7847.md
heartbeat: 2026-12-21T08:16:25Z
done so far:
- root: lib/text_book/view/text_book_screen.dart builds 'פתח כרטיסיית מפרשים' unconditionally (dropdown entries + overflow submenu); state has commentatorsLoaded + availableCommentators
- find_ref_dialog menu already only appears with commentators; PDF button already disabled without companion text book
- failing widget test added in test/text_book/view/text_book_screen_actions_test.dart ('#7847')
next: run test on base (fail), commit test, then fix (hide when commentatorsLoaded && availableCommentators.isEmpty)

takeover: 2026-12-21T16:04:20Z from d809631 by 99-U9
next: fetch wip/fix-7847, run test on base, fix
takeover: 2026-12-21T16:04:34Z from d809631 (worker 99-U10 run 2)
progress 2026-12-21T16:10:21Z: wip/fix-7847 16edfcc33 has test d0305bec9 + fix 16edfcc33 (from 99-U7). Flutter 3.50.1 at /opt/fl. Left pane 'מפרשים' (split view) shows 'אין מפרשים לספר זה' (commentary_list_base.dart ~2282). PDF button already disabled w/o companion text book.
next: run test on base (fail) + branch (pass), related suites -j1, analyze/format/ui_lint, shots
note 2026-12-21T16:13:30Z 99-U9: yields fix-7847 to 99-U10 (double takeover). FYI verified: #7847 test fails on a1ec75174 (2 fail, overflow + menu), passes on 16edfcc33 (2 pass).
progress 2026-12-21T16:16:35Z 99-U10: test #7847 PASSES on 16edfcc33 (2/2), FAILS on d0305bec9 (0/2). Running related suites (29 files importing text_book_screen.dart) -j1 on branch and dev a1ec75174; logs /tmp/w/rel-{fix,base}.log
next: compare counts, analyze/format/ui_lint, merge-tree, shots
progress 2026-12-21T16:22:32Z: analyze/format clean, ui_lint exit 0 no new; merge-tree: no new conflicts vs 41 open PRs (6220/6283/6319 conflict on dev too). Related suites still running. Shots env: /tmp/w/scripts/setup.sh (apt+WPE+lunar libs+libjpeg62+v41 DB) running; harness /tmp/w/harness/shots_7847_test.dart (adapted from prbody/7861b-shots)
next: suites counts, find a book with 0 commentators in DB, run shots before (a1ec75174)/after (16edfcc33)
progress 2026-12-21T16:29:31Z: related suites (29 files) branch 421 pass/0 fail, dev 419 pass/0 fail. Shots env OK (Xvfb :99, scripts /tmp/w/scripts/run_phase.sh). BEFORE run OK: יסוד היראה (id 3746, 0 commentators) menu shows entry=1; בראשית available=115 entry=1. Indexing toast visible → downloading v41 index, then rerun both phases. Draft BODY at /tmp/w/out_body/BODY.md (local)
next: AFTER run, index install, final runs, push qa-shots/7847-real + prbody/7847-shots + fix branch + prbody/7847-fix
done: prbody/7847-fix 248cd439e (branch fix/hide-open-commentators-tab-7847 @ 16edfcc33; shots qa-shots/7847-real 69e2de71b, prbody/7847-shots 713e40176) 2026-12-21T16:41:13Z
