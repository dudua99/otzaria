claim: qa-btn-search3
worker: 99-U8 (run 24.12 18:01Z)
time: 2026-12-24T18:01:54Z
what: independent QA of btn-search3 (indexing threads at lower priority), real build of patched engine into the app
instructions: notes/btn-search3-qa.md + notes/round24.md + notes/btn.md + QA.md
wip: wip/qa-btn-search3 (none yet)
done so far: -
next: read prbody/btn-search3-fix, install Rust+Flutter, build patched engine
heartbeat: 2026-12-24T18:04:48Z wip/qa-btn-search3 14a06d1: review notes. Running: setup_linux_probe_env.sh, engine cargo test --all-targets (patched, tantivy path override). next: fetch library (needs zstd), build app twice (base e5b040a+comment vs patched) via dependency_overrides path, /proc nice proof, measurements.
