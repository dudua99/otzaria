7783d (99-U10, 22.12): prototype of a stepwise, non-blocking index compaction in the search engine.
Base: Otzaria/otzaria_search_engine e5b040a (7.6.2). Apply: git apply engine-7783d.patch (in the engine repo root).
Adds SearchEngine::compaction_pending(&self), begin_compaction(&mut self), compaction_step(&self), end_compaction(&mut self)
and an #[ignore] test proto7783_search_latency_during_compaction (engine in Arc<RwLock> = what FRB RustAutoOpaque does).
Run: cd rust && cargo test --release --lib --no-run; then
  PER_MID=20000|60000 MODE=optimize|steps target/release/deps/search_engine-<hash> proto7783 --ignored --nocapture --test-threads 1
Index: 1 segment of 200k docs + a lone 824-doc segment (like v41) + 34 segments of PER_MID docs (bulk commits). Logs in logs/.
FRB code was NOT regenerated (prototype); the existing optimize tests pass (15/15).
