claim fix-7157rm by worker 00-C at 2026-12-17T04:38:01Z
instructions: FIX.md + notes/7157rm.md
plan: new branch from upstream/dev removing the existing commentator-navigation arrow + its code/l10n/tests; shots; prbody/7157rm-fix
wip: wip/fix-7157rm (none yet)
2026-12-17T04:44:41Z progress
wip: wip/fix-7157rm dd8c189ef (test commit 62e467072 + removal dd8c189ef on upstream/dev 03ad28b55)
done so far: removal in toolbar, text list, PDF panel, flat_items, en catalog; tests updated; flutter analyze clean
next: run related suites branch vs base (test/book_common test/pdf_book test/text_book/view), ui_lint, real shots per notes/linuxshots/SHOTS.md, BODY/VERDICT
2026-12-17T04:55:47Z progress: suites running (flutter test -j 1 test/book_common test/pdf_book test/text_book/view, branch + base worktree ../base). Shots env ready (apt, WPE+lunar libs, library v41+index). Shots test file = REPORT later (integration_test/shots_7157_test.dart, local).
next: after suites -> build BEFORE(upstream/dev 03ad28b55)/AFTER(dd8c189ef) shots, Xvfb 1280x800; then BODY/VERDICT
heartbeat: 2026-12-17T04:59:56Z (loop)

takeover: 2026-12-17T07:02:22Z from 43e21a54f1954c235b523e05784ac9788cfdd47a (worker 00-A)
