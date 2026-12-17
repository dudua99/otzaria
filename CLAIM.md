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
