7783b measurement harness (worker 99-U8, 22.12). Not for any PR.
- bench7783.rs.in: put in rust/examples/bench7783.rs of otzaria_search_engine; `XA)` -> `)` for v6.0.0/v7.0.1, -> `, None, None)` for v7.6.2; `XB)` -> `)` / `, None)`.
- addcb.py <rust/src/api/search_engine.rs>: adds *_stream_with_counts_cb copies (callback instead of FRB StreamSink) of the 3 stream functions the app calls; bench only.
- add_personal7783.rs (7.6.2 example): adds N synthetic personal books (InIndex, 400 lines each) to an index copy.
- Index: SeforimLibrary release v41-20261126162443 otzaria-library-index (schema 11, 8 segments, 7,934,869 docs). For 6.0.0/7.0.1 (max schema 10): hardlinked copy, meta.json without the stored-only `noteSpans` field, otzaria_index_meta schema_version 10.
- Run: bench7783 <index> 5 [kind-filter]; HL=1 also measures generate_index_*highlight_pattern + matcher over 100 rows.
- summ.py res-a.log res-b.log ... -> markdown table of median done_ms.
