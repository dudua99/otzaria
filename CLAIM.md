claim: 2026-12-31T07:04:47Z by 00-A
will: eng6351 bug per FIX.md + notes/dec31.md section eng6351
instructions: FIX.md + notes/dec31.md#eng6351
wip: wip/fix-eng6351 (none yet)
next: read notes, recheck issue, failing test
2026-12-31T07:10:34Z progress: branch fix/multiword-alternative-6351 from upstream/dev aa70ad07f. Finding: refusals in advanced_search_controls.dart _addAlternative AND search_word_options.dart _addAlternative (main + negative section). Engine rule: otzaria_query.dart ~L738 (takes = !partial && !sameSection && (1 word || ordered proximity)); app rule seforim_search_engine_operations.dart _multiWordAlternatives (+ <=64 variants, negatives never).
next: failing widget test (test/search/advanced_search_multiword_alternative_test.dart new rule), then predicate SearchQueryBuilder + pass from search_dialog.
2026-12-31T07:21:19Z progress: wip/fix-eng6351 b8e5945e8 (test c7261d34d fails on dev aa70ad07f: 2/2 in test/search/search_panel_surface_test.dart --plain-name '#6351'; fix passes + pinning test 5/5). Key: library default anyOrder=true -> multi-word query any order not supported by engine -> settings message.
next: highlight check (reader/PDF) of phrase alternative, related suites branch vs base (/home/user/base worktree), analyze/format/ui_lint, merge-tree vs open PRs, BODY/VERDICT.
2026-12-31T07:23:54Z progress: wip/fix-eng6351 f043abf0d (3 commits: test, fix, engine test test/search/seforim/phrase_alternative_test.dart 4/4). Finding: opened-book highlight (primed + fallback) does NOT paint a phrase alternative: engine per-word display matcher (SeforimSearchEngine otzaria/lib/otzaria_text_display.dart buildDisplayHighlight*/PreparedHighlightMatcher) -> Refs, not Fixes. Result snippets do mark it.
RUNNING: related suites branch & base: /tmp/w/run_suite.sh <dir> <log> with dirs from suite.txt = test/search + importers of touched files.
next: counts, ui_lint, merge-tree vs open PRs, BODY/VERDICT.
heartbeat: 2026-12-31T07:38:55Z (loop)
2026-12-31T07:41:00Z done: prbody/eng6351-fix 41d965a52 (READY, Refs #6351; branch fix/multiword-alternative-6351 @ 37979f80e)
