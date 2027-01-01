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
heartbeat: 2026-12-31T23:36:01Z
wip: wip/fix-split36 = refactor/split36 719ef2d52 (7 move commits)
done so far: search_scope_menu 1405->681 (summary, layout, part content, part view); pdf_search_screen 1771->1435 (result tile, part page_matches in 2 commits). split_check OK (MISSING 0, ADDED code 0, names 12->12). refcounts equal for the 4 moved public names.
running: fork CI Flutter Tests 53056296973 (branch) and 53056315040 (tmp/split36-dev = dev b9993cfda); flutter analyze; ui_lint
next: related tests locally, merge-tree vs 73 open PRs, Xvfb start, TABLE/VERDICT/BODY; delete tmp/split36-dev at the end
heartbeat: 2026-12-31T23:41:16Z — analyze whole project clean, ui_lint 0 new, baseline unchanged, merge-tree 0 new conflicts (73 PRs + 30 our branches). running: local related tests (test/pdf_book + test/search scope/dialog), linux debug build for Xvfb smoke (/tmp/s36/build.sh), fork CI 53056296973 / 53056315040
heartbeat: 2026-12-31T23:52:36Z — linux debug build OK, Xvfb start 70s no FLUTTER ERROR (no library). CI branch: Analyze+Build(Linux) success, shards running. local related tests branch running (-j2), dev worktree /home/user/s36base ready. TABLE.tsv drafted in /tmp/s36/out
heartbeat: 2027-01-01T00:03:45Z — local related tests branch done: +1531 -41 (pdf viewer/font-fallback native + a harness file; none in pdf_search/search_scope). running same set on dev in /home/user/s36base -> /tmp/s36/rel_dev.log. CI branch: all Linux shards success, Windows pending
done: prbody/split36-fix 7282dce (branch refactor/split36 @ 719ef2d52e, READY). tmp/split36-dev left (deletion blocked)
