claim: qa-6351e
worker: U1
started: 2026-12-22T11:56Z
instructions: QA.md + prbody/6351e-fix + notes/6351e.md + QUEUE line 1
wip: wip/qa-6351e (not yet)
done so far:
- engine cloned (Otzaria/otzaria_search_engine refactor still e5b040a), patches 0001-0004 git am clean
- reviewed diff: search path, highlight plan, display_highlight (build_display_highlight + from_terms, both used by app via generate_highlight_pattern / generate_index_highlight_pattern)
- running: cd rust && cargo test --release --lib (branch)
next: extra QA tests (slop, any_order, repeated word, options shift, 2 positions, vocalized, facets), base run, combine with 7625e patch, app branch check
heartbeat: 2026-12-22T11:56:02Z
