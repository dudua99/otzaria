claim: qa-8234 by worker 00-W1 at 2026-12-26T22:53:50Z
instructions: QA.md + QUEUE 8234 qa row + prbody/8234-fix
wip: wip/qa-8234 (not yet)
done so far: nothing
next: env setup, QA of fix/pdf-back-history-menu-8234 @ 3ebc81bc2

heartbeat: 2026-12-26T23:00:45Z
done so far:
- diff reviewed; text book ReaderBackButton has the same split button + foldable forward (text_book_screen.dart ~1246), so the wider threshold matches the text reader.
- "arrow only when it fits": AppTopBarFoldingRow lays out items with unbounded width (app_top_bar_overflow.dart:358), so a LayoutBuilder cannot decide; would need a new narrow-variant capability in the shared folding row -> not done, decision kept in BODY.
- flutter 3.50.1 in /opt/flutter, libgtk-3-dev installed (native assets need it)
next: run test/pdf_book/pdf_page_keys_test.dart on branch + on dev worktree /home/user/base, related tests, analyze/format, merge-tree, write prbody/8234-qa

heartbeat: 2026-12-26T23:09:11Z
- branch: test/pdf_book/pdf_page_keys_test.dart 36/36; analyze/format clean; ui_lint no new; merge-tree vs dev 29ee380c6 clean
- running: same test file on dev lib (git checkout upstream/dev -- lib in main checkout; restore with git checkout HEAD -- lib)
- added QA unit test 'בחירת מיקום קודם מהרשימה (issue #8234)' in test/pdf_book/pdf_location_history_test.dart (stale menu -> no change), not yet committed
next: commit QA test to fix/pdf-back-history-menu-8234, related tests branch vs base, prbody/8234-qa

heartbeat: 2026-12-26T23:14:45Z
- fail-on-base: branch test file on dev lib: 34/2 (new #8234 test: no chevron; the edited 320 #7665 case)
- QA test commit fec8a655f pushed to fix/pdf-back-history-menu-8234 (6/6 in pdf_location_history_test)
- running: flutter test -j 1 $(cat /tmp/related.txt) on branch -> /tmp/rel_branch.log (70 files: grep -rlE pdf_book_screen|pdf_reading_location|pdf_book_event|pdf_book_bloc|PdfBookScreen|pdf-back-location test, *_test.dart, without helpers/support); then same on dev lib (git checkout upstream/dev -- lib, branch tests except the 2 new ones)
next: compare counts, prbody/8234-qa
heartbeat: 2026-12-26T23:29:48Z (loop)
heartbeat: 2026-12-26T23:44:50Z (loop)

heartbeat: 2026-12-26T23:45:25Z
- related 70 files on branch fec8a655f: 965 pass / 0 fail. Dev run in progress (/tmp/rel_base.log).
- real shots: BEFORE done (dev 29ee380c6, /home/user/base), AFTER running (/home/user/after @ fec8a655f). Harness = /home/user/shots_8234_test.dart (will be in prbody/8234-shots).
next: AFTER shots, push qa-shots/8234-real + prbody/8234-shots, then prbody/8234-qa
heartbeat: 2026-12-26T23:59:52Z (loop)

heartbeat: 2026-12-27T00:01:47Z
- dev 70 files (dev versions of the 2 edited test files): 963/0; branch 965/0
- real shots done: before/after bar, after menu (real click on עמוד 5 -> page 5, back [3], forward [9,7]), split 322 (forward visible both)
- real sweep, text scale 1.0, window 1100: after folds forward below ~278 (visible at 278); before sweep running with shot at 262
next: before_narrow + after_narrow shots at 262, push qa-shots/8234-real + prbody/8234-shots + prbody/8234-qa
heartbeat: 2026-12-27T00:14:54Z (loop)

done: prbody/8234-qa b2ccabeff0807a2570f582ac88a0e33073ee8bd0 (READY; branch head fec8a655f; shots qa-shots/8234-real 3569ae769, report prbody/8234-shots 36537b12e) at 2026-12-27T00:18:33Z
