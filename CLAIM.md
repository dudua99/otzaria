claim fix-7671r
worker: 00-D
started: 2026-12-17T21:04:58Z
what: fix per FIX.md + notes/7671r.md (all-books search 0/few with 17,578 personal books)
instructions: FIX.md + notes/7671.md + notes/7671r.md
wip: wip/fix-7671r (none yet)
done so far:
- claimed
next: read prbody/7671-fix, investigate search filter on upstream/dev with many personal books
2026-12-17T21:08:02Z progress: reading engine otzaria_search_engine 7.6.1 (dev) source in /home/user/eng (pub.dev archive); app all-books filter = ["/"] (search_configuration.dart:156) -> engine facet_filter_query = one TermSetQuery on root facet; no per-book list, so personal-book count does not enter the filter. Expansion ranks before budget (since 4.0.0) -> 7.0.1 too.
next: Rust test (many personal docs + official doc, "/" filter, prefix+suffix) on 7.6.1 and 7.0.1; else NOT READY with measurements
2026-12-17T21:15:12Z progress: wip: wip/fix-7671r 22eda9c — Rust measurement test (17,578 personal docs w/ author facets + 8,789 affixed forms of each query word + 1 official doc) appended to otzaria_search_engine 7.6.1 rust/src/api/search_engine_tests.rs: all 6 queries (exact/affixes, "וסת המורכב","וסת","עשרה בטבת") find the official book, truncated=false. Run: cd <pkg>/rust && cargo test --release --lib issue_7671 -- --nocapture
next: same test on 7.0.1 (the reporter's engine, running now /home/user/eng/t701.log); then prbody/7671r-fix NOT READY with measurements (index content on that machine = remaining cause)
2026-12-17T21:23:31Z progress: FINDING — engine 7.0.1 (0.9.98.3): prefix+suffix search "וסת המורכב" with 8,789 personal books holding affixed forms -> official exact match counted (total 8790) but ranked LAST (8789/8790); exact (no affixes) and single word rank 0. Engine 7.6.1 (dev): rank 0 everywhere. Zero results NOT reproduced in either.
next: bisect 7.2.1 vs 7.3.0 running (/home/user/eng/t7.2.1.log, t7.3.0.log); then prbody/7671r-fix NOT READY (ranking already fixed on dev + zero results needs index measurement)
2026-12-17T21:30:29Z done: prbody/7671r-fix 4d6dabf (NOT READY: ranking already fixed by engine 7.3.0 / 05ab08239; zero results not reproduced, reporter questions)
