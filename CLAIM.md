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
