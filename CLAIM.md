claim qa-7625r
worker: 99-U9
started: 2026-12-21T07:09:33Z
instructions: QA.md + notes/7625r.md + prbody/7625r-fix
next: read notes
instructions: QA.md + notes/7625r.md + prbody/7625r-fix + queue line 7625r qa
next: checkout feat/search-nav-scroll-7625r, verify failing-first tests on old head edae63571, suites
done so far:
- 4 new tests fail on old head 7ebcbdc7c(+getter shim), 4 #7737 tests pass there
running: suites test/search test/semantic_search + test/design_system/responsive/search_tools_responsive_test.dart test/navigation/custom_title_bar_test.dart test/navigation/search_tab_running_indicator_test.dart test/navigation/small_screens/small_screens_chrome_navigation_test.dart test/navigation/small_screens/small_screens_fixture.dart test/personal_notes/personal_notes_query_plan_test.dart test/support/personal_notes_search_host.dart test/tool/perf_probe/search_first_paint_test.dart  on branch (qa @ 542f36e34) and ../base (upstream/dev a1ec75174)
next: counts, analyze/format/ui_lint, merge-tree, finding-3 measurement, BODY/VERDICT/REPLY
heartbeat: 2026-12-21T07:26:01Z (loop)
