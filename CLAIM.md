claim fix-7625f
start: 2026-12-22T13:39:22Z
instructions: FIX.md + notes/7625f.md
next: clone engine fork, reproduce race
heartbeat: 2026-12-22T13:48:07Z
finding: race proven (bg reclaim merge rewrites 5 segs; relevance positions change; old binary fails 3/40 under CPU load). fix: disable_auto_merge in test + ranking_fixture
next: 200x loops, full suites, fmt, clippy, format-patch
