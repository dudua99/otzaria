claim fix-7625t
claimed: 2026-12-22T07:32:57Z by worker 99-U7
instructions: FIX.md + notes/7625t.md
wip: wip/fix-7625t (none yet)
done so far:
- claimed
next: step B — check engine 7.6.2 API for per-facet rank/offset + merged siblings
progress 08:30Z:
- engine 7.6.2 (pub cache) has NO API for a facet's position in the ranking. Dart API list checked; nothing like locate/first offset.
- flat search with order catalogue or generation: results are ordered by (book rank, line), so the start offset of category F = sum of bookCounts of books whose rank is below F's first book. The app could compute this from the order mapping it pushes (setBookOrder), with no engine change. Relevance order and grouped mode can NOT be computed this way, so the engine is needed.
- grouped: GroupAcc keeps at most MERGED_SIBLINGS_CAP=10 siblings (search_engine.rs:4736, push at ~23771), so a category whose hits are all beyond the cap is invisible to the app. This is the review's -1.
- engine already keeps the FULL ordering: flat in page_cache (full.slice), grouped in grouped_cache (finalize_grouped(...,u32::MAX,0), ~19637).
- API design: locate_facets(request, facets) -> [ {facet, first_index} ]. Flat: run Q AND F, take the address set, return the first index in the full ordering. Grouped: run Q AND F with the group key, take the key set, return the first index in the sorted groups.
next: prototype the Rust API + a Rust test (13 books / 13 categories / one identical line), save the patch on wip/fix-7625t, then VERDICT NOT READY + NEEDS ENGINE.
heartbeat 2026-12-22T07:36:33Z: engine prototype written in a scratch copy of otzaria_search_engine 7.6.2: locate_facet_exact + locate_in + GroupKeyCollector + 2 rust tests. Running: cargo test --lib locate_ (long first compile). Patch goes to wip/fix-7625t as engine-7625t.patch
done: prbody/7625t-fix 0d53474 (NOT READY: NEEDS ENGINE; patch wip/fix-7625t e4460e8)
