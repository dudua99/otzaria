claim: 2026-12-31T07:04:47Z by 00-A
will: eng6351 bug per FIX.md + notes/dec31.md section eng6351
instructions: FIX.md + notes/dec31.md#eng6351
wip: wip/fix-eng6351 (none yet)
next: read notes, recheck issue, failing test
2026-12-31T07:10:34Z progress: branch fix/multiword-alternative-6351 from upstream/dev aa70ad07f. Finding: refusals in advanced_search_controls.dart _addAlternative AND search_word_options.dart _addAlternative (main + negative section). Engine rule: otzaria_query.dart ~L738 (takes = !partial && !sameSection && (1 word || ordered proximity)); app rule seforim_search_engine_operations.dart _multiWordAlternatives (+ <=64 variants, negatives never).
next: failing widget test (test/search/advanced_search_multiword_alternative_test.dart new rule), then predicate SearchQueryBuilder + pass from search_dialog.
