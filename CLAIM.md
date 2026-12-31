worker: 00-D
claimed: 2026-12-31T21:00:01Z
plan: speed36 perf per notes/dec31.md sections speed31 and speed35 (split view: commentary at the side while scrolling), branch perf/side-3112
instructions: FIX.md + notes/round29.md perf rules + notes/dec31.md speed31/speed35
update: 2026-12-31T21:04:13Z
finding (candidate): _isLinksWindowSufficient compares only with the LAST fetched window (_loadedLinksStart/End), while _onUpdateLinks keeps links for +-400 lines (linksRetainMarginLines) -> scrolling back over lines already shown re-runs getBookLinksInRange + processLinksForState + list rebuild.
measuring: local-only counters patch (db.linksInRange, db.linkContent, db.contentWindow, build.commentaryItem) + integration_test/side36_test.dart (split view, Bereshit, 3 commentators, wheel 200 down/up/down/up, 3 runs), library v45, debug Linux build in /home/user/shots on dev f7585107a. Not pushed yet.
next: numbers on dev; count test (bloc, fake repo) failing; fix (track covered range = union clipped to retain range); numbers after; TABLE/BODY/VERDICT
heartbeat: 2026-12-31T21:19:16Z (loop)
heartbeat: 2026-12-31T21:34:20Z (loop)
heartbeat: 2026-12-31T21:49:22Z (loop)
update: 2026-12-31T21:50:47Z
branch perf/side-3112 @ 51377b8ee pushed: f78ad0806 test + 4bd760f0b fix (links window counts retained lines), 225b262d2 test + 6be3b092e format + 51377b8ee fix (TargetLineLinksService cache 256->400; root 536e2436c made every pane item use the context-menu cache of a68227f79).
dev real-app numbers (1 run, /tmp only, see wip after push): per 200-line pass back over shown lines 39-48 target-line re-reads; 500-line back: 3 link windows (~1050 lines) + 37 re-reads.
running: AFTER measurement 3 runs (run36.sh RUNS=3), then dev 3 runs; related tests branch/dev running (/tmp/w/b36.log d36.log)
next: TABLE.tsv, BODY, VERDICT, merge-tree vs open PRs, analyze
heartbeat: 2026-12-31T22:04:25Z (loop)
done: prbody/speed36-fix 7083245ca (branch perf/side-3112 @ 51377b8ee, data wip/fix-speed36 @ e19d1ae8da959ad86182e2e0e4291f41cd2f5ca3) 2026-12-31T22:16:57Z
heartbeat: 2026-12-31T22:19:27Z (loop)
