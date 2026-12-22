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
heartbeat: 2026-12-22T10:32:31Z
wip: wip/fix-6351e 383f80fbe0ca8ba6a9d4e4ec00b36503558a1b09 (engine-6351e.patch: b89bd30 tests, 293ec41 query fix, 3fa8c31 in-book display highlight via PreparedHighlightMatcher::from_alternatives; app-6351e.patch: revert #7444 block + test now expects the alternative added)
done so far: 4 search tests fail on e5b040a/pass; display tests (2) fail before 3fa8c31/pass; branch full lib suite after 293ec41: 1223 passed 0 failed 36 ignored
running: full cargo test --release --lib (branch 3fa8c31) -> /tmp/w/eng_branch2.log, clippy; app widget test
next: base suite on e5b040a, prbody/6351e-fix (BODY = Hebrew engine PR body, VERDICT NOT READY: owner OK / engine release + pin needed)
done: prbody/6351e-fix 92ee13c43af71b61406293c31137f19b91854129 (2026-12-22T10:41:57Z); wip/6351e 8bf80748f; app feat/phrase-alternative-6351e a0cd6ec3a
