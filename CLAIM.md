claim: qa-find8237
start: 2026-12-31T12:36:01Z
worker: 00-D
instructions: QA.md + notes/dec31.md section find8237 + SHOTS.md
plan: independent QA + real shots of feat/find-ref-personal-pdf-outline-8237 @ bf78a0a4e
done so far:
- flutter 3.50.1 at /opt/flutter; apt gtk deps installed (needed for super_native_extensions build)
- fail-on-base: new test 2 fail on dev aa70ad07f, 4/4 pass on branch bf78a0a4e
- code review: errors (missing/encrypted) -> [] in ReferenceBooksCache._parsePdfOutlineEntries; bounded by maxSecondaryTocLookups=50
next: own break-it tests (200 PDFs, cancel, same-name library book), related tests branch vs base, analyze/format/ui_lint, merge-tree, real shots
heartbeat: 2026-12-31T12:45:56Z
progress 2026-12-31T12:51:22Z:
- own QA tests (not pushed yet, /tmp only): 200 PDFs -> 50 outline reads max; cancel stops after 1; empty outline ok; 5000 entries ok
- merge-tree vs dev aa70ad07f + 63 open PRs: no new conflict; analyze/format clean; ui_lint rc=0
- running: test/find_ref + 12 importers, branch then base (flutter test -j 1)
next: real shots (WPE env + v44 lib being prepared), harness shots_8237_test.dart: personal folder with PDF 'סיכומי בדיקה' outline 'סימן קכח' p6
heartbeat: 2026-12-31T13:04:41Z (loop)
progress 2026-12-31T13:06:15Z:
- KEY FINDING: real app on dev aa70ad07f already finds personal PDF bookmarks (folder scan writes outline to user_books tocEntry since 9bd9b2136, 14.1.2026), nested too. Fix premise wrong; branch only matters when DB toc rows are missing (old books: rescan skips existingBookId) and changes matching when DB toc doesn't match tail.
- QA commit a230baf7a pushed (2 guard tests). suites: branch 1691/0/6, base 1687 pass + 2 fail(new test)/6
- harness /tmp only; running BEFORE 3 (old book simulated by deleting its tocEntry), then AFTER in /home/user/shots worktree
next: AFTER run, compare ROWS dev vs branch, verdict (likely NOT READY / rework), shots to qa-shots/8237-real
done: prbody/find8237-qa a55fd05 (NOT READY / NEEDS REPORT; QA commit a230baf7a on feat branch; shots qa-shots/8237-real 7465400db) 2026-12-31T13:12:11Z
