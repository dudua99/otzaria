claim: fix-btn-search3
time: 2026-12-24T15:41Z (claimed)
worker: 99-U9
instructions: WORKER.md + notes/btn-search3.md + notes/round24.md + notes/btn.md (0,8,9,11) + prbody/btn-search2-fix VERDICT
wip: wip/fix-btn-search3 841d91b
done so far:
- worktree /home/user/s3 on perf/indexing-btn-search3 = upstream/dev 321f6da86; probe files from perf/action-probe-btn 68c650bb3 uncommitted
- running: tool/perf_probe/setup_linux_probe_env.sh, fetch_real_library.sh --with-index (logs /home/user/work)
next: series.sh finishing (A/B/C weak scroll); then engine cargo test (Cargo.toml tantivy -> local path /home/user/eng/tv, never committed), tantivy indexer tests; then D series with the real patched engine if time
heartbeat: 2026-12-24T16:11:57Z
numbers: weak 40% quota, scroll 800 lines ברכות median: A no indexing 16.6 s; B indexing 40.4 s; C indexing + engine threads nice 19 31.4 s (-22%), max_build 203->100 ms (measure/summary-quota40.txt)
