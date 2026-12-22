claim qa-7625e
2026-12-22T08:29:11Z worker 99-U8: QA per QA.md of wip/7625e @ 4169b9a (engine-7625e.patch) -> prbody/7625e-qa
instructions: QA.md + notes/7625e.md + prbody/7625e-fix
wip: wip/qa-7625e (none yet)
next: read prbody/7625e-fix + notes
2026-12-22T08:31:04Z heartbeat
done so far:
- code review of locate_in vs collect_page/collect_grouped/finalize_grouped/BoundedGroups: same collectors, same group ordering tuple, top-k property holds -> locate index consistent
running: cargo test --release --lib (patched) in /tmp/w/eng/rust; download of v41 index to /tmp/w/dl
next: base test counts (e5b040a), measure harness base vs patched (grouped/flat search speed, outlier 403ms/153MB), FRB reproducibility
2026-12-22T08:40:00Z heartbeat
done so far:
- cargo test --release --lib: patched 1224/0/36, base e5b040a 1219/0/36
- v41 index extracted at /tmp/w/dl/idx/index (sha ok)
- harness /tmp/w/qa7625/qa_locate.rs (brute force vs locate) + qa_speed.rs (existing paths base vs patched)
next: run harnesses (cp to rust/examples, cargo run --release --example ...)
