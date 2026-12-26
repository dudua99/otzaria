claim: 2026-12-26T20:47:02Z UTC worker 00-E
item: 8257 bug (new-issues sweep)
instructions: FIX.md + notes/in/8257.md
wip: wip/fix-8257 (none yet)
done so far:
- claimed
next: read notes/in/8257.md, recheck
heartbeat: 2026-12-26T20:51:26Z
done so far:
- recheck: issue open, no PR covers it, no maintainer comment
- finding: SemanticSearchResultsScreen never requests focus when shown (only on pointer down, line ~664); regular search tab does (TantivyFullTextSearch._requestSearchFieldFocus, #1349 18efac8b7); reading_screen skips tab-content focus for Screen.search; main_window restoreFocus returns early for Screen.search
next: failing widget test (restored semantic tab shown -> focus inside its content), then fix in semantic_search_results_screen.dart; Windows native part not reproducible here
heartbeat: 2026-12-26T20:57:24Z
- wip/fix-8257 d7d19e38d: test dea103901 (fails 3/3 on dev), fix d7d19e38d (passes 3/3)
next: related tests branch vs base (/tmp/rel2.txt list = test/semantic_search + importers), ui_lint, merge-tree vs open PRs, then prbody
done: prbody/8257-fix 9e1c843 (2026-12-26T21:04:16Z)
