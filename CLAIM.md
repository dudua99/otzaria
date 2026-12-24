claim qa-btn-search5
worker: 99-U9
started: 2026-12-24T22:47:00Z
instructions: QA.md + notes/btn-search5-qa.md
wip: wip/qa-btn-search5 (none yet)
done so far: -
next: read prbody/btn-search5-fix, build engine
heartbeat: 2026-12-24T23:00:30Z
wip: wip/qa-btn-search5 771858f (qa_stress_tests.rs = my stress test; register in rust/src/lib.rs under #[cfg(test)])
engine tree: wip/fix-btn-search5-engine; step1+2 needs Otzaria/tantivy 08766af + PATCH-tantivy.diff as local path dep
done so far:
- step1 cargo test --locked --lib 1222/0/36 ignored; fmt clean; clippy --locked --all-targets 2 pre-existing dead-code warnings
- code read: lock order engine(tokio FIFO RwLock via FRB)->writer slot OK; caches keyed by snapshot/generation; RetiredSnapshots overflow = memory only
- step1+2 stress 60s (3 searchers, indexer, 2 committers, reopen every 7s): no deadlock, no partial batch, docs exact; nice: only tantivy index/merge/segment_updater/prepare/docstore-compressor lowered
next: step1 stress, kill -9 x5, FRB regen diff, write verdict
