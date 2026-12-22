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
- combo 6351e+7625e (7625e on top, only trivial append conflict in search_engine_tests.rs): 1240/0/36 incl. new qa_locate_with_multi_word_alternative_matches_the_stream
- e2e Dart test (scratch, wip qa_tmp_dart): QA lib -> search t1,t2 + PDF typed 3/phrase 4; original patch lib -> PDF typed 0/phrase 0
- app branch suites with QA lib: 3741 passed ~5 skipped -1 (search_engine_library_test binary stamp)
- real v41 index measured (wip qa/measure-*.txt)
next: app suites on upstream/dev running (log /tmp/w/app_base.log; flutter test -j 1 test/search test/pdf_book test/history test/library/view, no env var); BODY+VERDICT drafted (in wip after this); then push prbody/6351e-qa
heartbeat: 2026-12-22T13:27:48Z (base app suite running)
