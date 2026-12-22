claim: qa-6351e
worker: U1
started: 2026-12-22T11:56Z
instructions: QA.md + prbody/6351e-fix + notes/6351e.md + QUEUE line 1
wip: wip/qa-6351e 7c2bf69 (series/0001-0006 on engine e5b040a; 0005 = my PDF fix, 0006 = my QA tests)
done so far:
- patch as given: cargo test --release --lib 1225/0/36 (matches report)
- FOUND BUG: PDF word highlight (HighlightMatcher.find_pdf_word_matches via generate_index_highlight_pattern) returns NOTHING when a multi-word alternative exists (from_alternatives has no pdf_word_slots) -> fixed in 0005 + test multi_word_alternative_paints_pdf_words
- QA tests (0006): global slop, any_order (limitation confirmed), word in phrase+query, two phrase positions, options shift, count, single-word identical: all pass
- app branch feat/phrase-alternative-6351e a0cd6ec3a = exact revert of 20aae0e80 (#7444)
- base e5b040a suite 1219/0/36; branch+QA 1233/0/36; clippy 2 pre-existing warnings only; fmt ok
- PDF regression proven: typed word 3 matches on e5b040a, 0 with 0001-0004
- app: dart format/analyze clean, ui_lint --check ok
next: combo run (7625e on top: only test-file append conflict) in progress -> app flutter tests with OTZARIA_SEARCH_ENGINE_LIBRARY_PATH=lib built from wip series; write prbody/6351e-qa
heartbeat: 2026-12-22T12:27:47Z
