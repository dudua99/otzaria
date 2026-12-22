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
2026-12-22T08:54:29Z heartbeat
done so far:
- real-index brute force (qa_locate.rs): 90/90 cases locate == first target in full paged ranking (2 queries x 5 targets x flat/identical/section x 3 orders), BAD=0
- existing paths speed base vs patched: within -3%..0%, same counts
- FINDING: flat catalogue locate on "אמר" heap peak 348 MB per call (counting allocator), first phrase locate 518 ms / 216 MB; cause TopNComputer 2*top_n per segment with top_n=total. Fix report said <=43 MB (RSS based).
running: cargo install flutter_rust_bridge_codegen 2.13.0 (FRB reproducibility)
next: FRB regen diff, write prbody/7625e-qa (likely NOT READY: PERF two-pass)
2026-12-22T09:06:26Z heartbeat
done so far:
- QA fix in /tmp/w/eng (uncommitted yet): locate_in flat+book order = two passes (top-1 of query AND target, then RankedBeforeCollector count). Real index: 90/90 OK; "אמר" flat cat 348MB/150ms -> 1.5MB/27ms
- outlier 403ms explained: first facet-filtered phrase search in a process costs ~460ms also without locate (pre-existing warm-up)
running: cargo test --release --lib with the fix
next: commit fix to engine, regenerate engine-7625e.patch (5 commits), push wip/7625e ff, FRB check, prbody/7625e-qa
2026-12-22T09:28:32Z done: prbody/7625e-qa 85483ea (READY + OWNER DECISION; QA fix 45f8bc6 in engine-7625e.patch, wip/7625e @ 42ac0b894)
