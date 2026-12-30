claim: 2026-12-30T08:18:18Z worker 99-U1
instructions: FIX.md + notes/pal30.md section regex8514
plan: ledger of RegExp on main isolate, measure superlinear ones
heartbeat: 2026-12-30T08:22:13Z
wip: wip/fix-regex8514 d0d2dde4a
done so far:
- ledger extraction (867 literal + 8 dynamic RegExp), regexploit static scan
- empirical fuzz running (fuzz.dart)
next: classify SUPER rows by caller (main isolate? realistic input size?), then measure on real library text
heartbeat: 2026-12-30T08:33:09Z
done so far:
- fuzz (pumped inputs n=1.5k vs 6k): 53 quadratic rows, all need pathological input (unterminated '<', long whitespace/digit runs)
- real text (library v44, mix 1MB, 300 longest lines, notes): every literal regex linear on real text; worst 0.37 s/MB (\p classes)
- user regex queries run in the engine (native), not Dart RegExp; app report redaction runs in Isolate.run
next: main-isolate continuations after await (Isolate.run / db worker results) that run regex over book-sized data; library update refresh path; dynamic patterns
