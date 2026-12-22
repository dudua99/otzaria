claim fix-7625f
start: 2026-12-22T13:39:22Z
instructions: FIX.md + notes/7625f.md
next: clone engine fork, reproduce race
heartbeat: 2026-12-22T13:48:07Z
finding: race proven (bg reclaim merge rewrites 5 segs; relevance positions change; old binary fails 3/40 under CPU load). fix: disable_auto_merge in test + ranking_fixture
next: 200x loops, full suites, fmt, clippy, format-patch
heartbeat: 2026-12-22T14:06:40Z
done: locate_ x200 pass, fmt ok, clippy semantic-mock 0 warnings
running: cargo test --locked --all-targets (--features semantic-mock, then default) in /home/user/dudua99/otzaria_search_engine
done: prbody/7625f-fix 77b71de80 (2026-12-22T14:16:16Z)
