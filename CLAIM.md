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
