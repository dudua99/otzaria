claim: fix-7783d — worker 99-U10
2026-12-22T14:56:50Z claimed: research/fix 7783d per notes/7783d.md + notes/rest22.md -> prbody/7783d-fix
instructions: WORKER.md + FIX.md + notes/7783d.md
wip: wip/fix-7783d (none yet)
next: read notes
2026-12-22T15:03:14Z heartbeat
done so far:
- engine 7.6.2: optimize(&mut self) = take writer + merge loop (select_level_to_compact) under FRB write lock -> searches wait (QA 7783c: 19.2s). getSegmentCount() exists in Dart API. No stepwise/cancellable API.
- tantivy (Otzaria/tantivy 08766af) IndexWriter::merge(&mut self) returns FutureResult; the merge itself runs on the segment-updater pool -> engine can start merges under &mut and wait under &self.
- app: startup with nothing unindexed -> CheckIndexStatus only (no run, no writer); ypl 89a3260e5: startup cleanup deliberately does not request heavy optimize. optimize opens the writer lazily (ensure_writer) and leaves it open.
next: prototype engine split compaction (begin(&mut)/step(&self)/end(&mut)) in /tmp/otzaria_search_engine, Rust test measuring search latency during compaction vs optimize on a synthetic 40-segment index
2026-12-22T15:14:51Z heartbeat: prototype in /tmp/otzaria_search_engine (base e5b040a): compaction_pending/begin_compaction/compaction_step(&self)/end_compaction + #[ignore] test proto7783_search_latency_during_compaction (Arc<RwLock> like FRB; MODE=optimize|steps). Building: cargo build --tests --release (long). Patch will be pushed to wip/fix-7783d.
2026-12-22T15:43:06Z done: prbody/7783d-fix 11fffd47e11c53706aef5af9eb0029246ecdaea8 (wip/fix-7783d bfe9de5)
