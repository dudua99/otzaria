claim: fix-btn-search3
time: 2026-12-24T15:41Z (claimed)
worker: 99-U9
instructions: WORKER.md + notes/btn-search3.md + notes/round24.md + notes/btn.md (0,8,9,11) + prbody/btn-search2-fix VERDICT
wip: wip/fix-btn-search3 c2bed62
done so far:
- worktree /home/user/s3 on perf/indexing-btn-search3 = upstream/dev 321f6da86; probe files from perf/action-probe-btn 68c650bb3 uncommitted
- running: tool/perf_probe/setup_linux_probe_env.sh, fetch_real_library.sh --with-index (logs /home/user/work)
next: cargo test engine (thread_priority) + tantivy indexer:: running (logs /home/user/work/se-test.log, tv-indexer.log); then prbody
heartbeat: 2026-12-24T16:39:26Z
numbers: weak 40% quota, scroll 800 lines ברכות median: A no indexing 16.6 s; B indexing 40.4 s; C indexing + engine threads nice 19 31.4 s (-22%), max_build 203->100 ms (measure/summary-quota40.txt)
numbers2: 1 full core no quota, nice 10: A 13.6 s, B 17.8 s, C 14.4 s (-19%); books during scroll B 80 / C 40 (measure-1core)
