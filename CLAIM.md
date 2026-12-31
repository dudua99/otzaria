claim: split36 by worker 00-B at 2026-12-31T23:23:02Z
instructions: FIX.md + notes/dec31.md sections split31d, split32, "split* rows" + notes/round29.md
plan: split the long files left after split35 (branch refactor/split36), result prbody/split36-fix
heartbeat: 2026-12-31T23:27:08Z
files: lib/pdf_book/view/pdf_search_screen.dart (1771), lib/search/view/search_scope_menu.dart (1405) — no open PR (73 open PRs fetched, merge-base diff), no unmerged current branch of ours (taam8469 merged; old feature branches with stale bases ignored), no baseline.json entry. Skipped: library_panel (perf/screens-3112 speed34), calendar_event_dialog (rem8669), alt_toc_sidebar_view (re8535), tabs_bloc (split31b has a ready split branch)
branch: refactor/split36 from upstream/dev b9993cfda
next: read files, plan subjects, one commit per new file; wip/fix-split36
heartbeat: 2026-12-31T23:32:33Z
wip: wip/fix-split36 a6243c0e17
done so far: search_scope_menu.dart 1405->1018 in 3 move commits (search_scope_summary.dart, search_scope_menu_layout.dart, part search_scope_menu_content.dart = private extension); analyze clean on lib/search/view + test/search
next: pdf_search_screen.dart: SearchResultTile -> pdf_search_result_tile.dart; part pdf_search_page_matches.dart (lines _goToMatchOnPage.._preparePageWordHighlights as private extension); then proofs (split_check, refcounts, flutter analyze, tests branch vs dev, merge-tree, Xvfb start)
