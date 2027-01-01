claim: 2027-01-01T01:27:03Z worker 00-C
unit: split38 refactor (split long files after split37)
instructions: FIX.md + notes/dec31.md split31d/split32/split* rows + notes/round29.md
heartbeat: 2027-01-01T01:29:05Z
base: upstream/dev 23f98fdfd; open PRs 73 (search API), our unmerged branches since 27.12 checked (touched-file lists)
plan: free long files = plugin_webview_host (one mixin), full_text_settings_widgets 1024 (baseline entries stay), adaptive_side_pane (one widget), search_navigation_tree 970, calendar_location 960 (const data, one subject)
- search_navigation_tree.dart: model classes 714-end -> part search_navigation_tree_rows.dart
- full_text_settings_widgets.dart: WordOrderCheckbox -> word_order_checkbox.dart (real, exported), FuzzyDistance -> part (uses private _ScopeAndMatchMenu which has baseline)
wip: wip/fix-split38
next: do the moves on refactor/split38
heartbeat: 2027-01-01T01:35:17Z
- wip/fix-split38 @ be0b4ff47a: 3 move commits on upstream/dev 23f98fdfd: search_navigation_tree 970->714 (+part rows 259), full_text_settings_widgets 1024->728 (word_order_checkbox.dart 96 real+export, part fuzzy_distance 217). split_check OK (ADDED code 0, NAMES 21->21). docs path of FuzzyDistance updated.
next: flutter analyze, ui_lint, ref counts, tests branch vs dev (fork CI + local related), merge-tree, Xvfb start, BODY/VERDICT/TABLE
heartbeat: 2027-01-01T01:43:01Z
- flutter analyze clean, ui_lint 0 new, baseline unchanged, ref counts equal (13 names), merge-tree vs 73 open PRs + our 155 branches: 0 new
- fork CI: branch run 53070289170 (refactor/split38 be0b4ff47), dev run 53070291365 (tmp/split36-dev ff to 23f98fdfd)
- local: 26 related test files running (bash /tmp/cw/lx/tests.sh: branch then ../base); Linux build env set (setup.sh as in SHOTS.md)
next: collect counts, flutter build linux --debug + Xvfb 70s start, BODY/VERDICT/TABLE -> prbody/split38-fix
done: prbody/split38-fix d1f2483484 (branch refactor/split38 @ be0b4ff47a) 2027-01-01T02:06:44Z
