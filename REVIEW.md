# qa-btn-search3 — review notes (99-U8, 24.12)
Base: otzaria_search_engine e5b040a + PATCH; Otzaria/tantivy otzaria-0.27 08766af6 + PATCH. Both patches apply cleanly.
1. Only one production IndexWriter in the engine (search_engine.rs open_writer) -> thread_start covers it; other writers are tests.
2. tantivy IndexWriterOptions uses bon::Builder: Option<fn()> field is optional, existing callers unchanged.
3. docstore-compressor-thread (tantivy store_compressor.rs, spawned from the indexing thread per segment): on Linux/Android it INHERITS nice 10 (nice is per thread, inherited at clone); macOS pthreads inherit QoS; on WINDOWS thread priority is NOT inherited -> compressor stays NORMAL there. To quantify (CPU share of the compressor during indexing).
4. Priority inversion paths: searches are &self; add_library_books is &self (concurrent with search); commit/add_documents_batch/upsert/delete are &mut self (FRB RwLock write) -> a search during commit waits for the (now low-priority) writer threads. To measure: library search latency during indexing, base vs patched.
5. preparation_cpu: caller blocks in pool.install on the low-priority prepare pool; callers run inside add_library_books (&self) -> no lock held against search.
6. Engine full `cargo test --all-targets --no-fail-fast` (patched engine + patched tantivy pinned by git rev, as the PR will be): 1274 passed, 0 failed, 42 ignored.
7. Added Windows (GetThreadPriority -1 inside / 0 outside, + prepare pool) and macOS (qos_class_self == UTILITY inside, != outside) tests to thread_priority.rs (PATCH-otzaria_search_engine.diff here).
