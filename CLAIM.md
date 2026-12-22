claim: 2026-12-22T15:59:29Z worker 99-U7
key: fix-7783e
instructions: notes/7783e.md + prbody/7783d-fix + wip/fix-7783d
wip: none yet
next: read prototype, clone engine
wip: wip/fix-7783e 0c3a42a (format-patch 0001 tests, 0002 code on engine e5b040a)
done so far:
- API: begin_compaction(&mut)->bool / compaction_step(&self)->bool / end_compaction(&mut); compaction_pending dropped (begin returns false); shared next_compaction with optimize; writes during compaction -> clear error; end without begin no-op; end after close keeps closed
- 9 tests pass (cargo test --lib compaction)
next: FRB regen (codegen 2.13.0 + cargo-expand 1.0.127 + flutter 3.47.7 dart format), Dart API/CHANGELOG, fmt/clippy/full tests, 100x loop, measurement
heartbeat: 2026-12-22T16:05:38Z
- commits on engine branch feat/stepwise-compaction-7783: tests 8886ab0, code bac7efe, generated 22c53b4 (FRB 2.13.0 + cargo-expand 1.0.127 + flutter 3.47.7; regen on base = no diff), docs eb57b7a
running: /tmp CI script (fmt, clippy default+mock, cargo test --all-targets default+mock) ~30-60 min; re-run: see rust-quality.yml
next: 100x loop of new tests under load, measurement with proto bench adapted, merge-tree vs engine PRs #123 #125 #126, prbody/7783e-fix
heartbeat: 2026-12-22T16:20:41Z (loop)
done: prbody/7783e-fix 18a9322 (engine branch feat/compaction-without-engine-lock-7783 @ 7165cac, patches 0001-0005)
