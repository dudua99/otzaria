claim: 2026-12-30T08:18:18Z worker 99-U1
instructions: FIX.md + notes/pal30.md section regex8514
plan: ledger of RegExp on main isolate, measure superlinear ones
heartbeat: 2026-12-30T08:22:13Z
wip: wip/fix-regex8514 d0d2dde4a
done so far:
- ledger extraction (867 literal + 8 dynamic RegExp), regexploit static scan
- empirical fuzz running (fuzz.dart)
next: classify SUPER rows by caller (main isolate? realistic input size?), then measure on real library text
