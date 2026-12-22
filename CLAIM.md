claim: fix-6351e
time: 2026-12-22T10:09:08Z
worker: 99-U8
instructions: FIX.md + notes/6351e.md (engine patch, our fork only, NO PR)
wip: wip/fix-6351e (not yet)
done so far: -
next: read prbody/6351s13-fix + 6351d-qa, clone otzaria_search_engine main, failing Rust test
heartbeat: 2026-12-22T10:19:16Z
wip: wip/fix-6351e a35ef417bc0801ab8420507e7401a9d7d583d323 (engine-6351e.patch = 2 commits on otzaria_search_engine refactor e5b040a: b89bd30 tests, 293ec41 fix)
done so far:
- 4 Rust tests (search_engine_tests.rs multi_word_*) FAIL on e5b040a, PASS with fix (cargo test --release --lib multi_word_)
- design: hebrew_query::phrase_alternative_variants rewrites each multi-word alt as adjacent words (spacing "0", later positions shifted), OR'd in build_advanced_query_ranked; highlight alternatives carry own Proximity
next: full engine cargo test --release --lib (base vs branch), clippy, check in-book highlight (generate_index_highlight_pattern / display_highlight) + facets, app branch removing #7444 block, prbody
