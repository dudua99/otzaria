claim: 8176 fix
time: 2026-12-25T07:41:40Z
worker: 00-W4
plan: #8176 page-shape view shows text before commentary markers (re-renders); FIX.md + notes/in/8176.md
instructions: FIX.md + notes/in/8176.md (+ prbody/btn-comm2-fix)
wip: wip/fix-8176 94a70d016
done so far:
- failing tests: test/text_book/bloc/initial_anchor_markers_single_render_test.dart (8176) + test/text_book/view/page_shape/page_shape_initial_links_cover_test.dart (red on dev)
- fix committed 94a70d016 (bloc: no longer skip anchor query for page shape; page shape main text wrapped in InitialLinksCover); both tests green
- root cause af0c46f6f (#6610 excluded page shape)
next: run related suites branch vs base (test/text_book/view/page_shape, test/text_book/bloc), analyze, ui_lint, merge-tree vs open PRs, BODY/VERDICT
heartbeat: 2026-12-25T07:52:20Z
heartbeat: 2026-12-25T08:07:44Z (loop, running test/text_book suites branch+base: flutter test test/text_book -j 1 -r expanded)
heartbeat: 2026-12-25T08:22:46Z (loop, running test/text_book suites branch+base: flutter test test/text_book -j 1 -r expanded)
done: prbody/8176-fix b49099bca (fix/page-shape-initial-links-8176 @ 94a70d016) 2026-12-25T08:24:30Z
