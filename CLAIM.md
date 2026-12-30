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
heartbeat: 2026-12-30T08:47:37Z
KEY FINDING: reporter commit = 4c3b02908ceef3bd30d33ee77da4ca017cd4fee4 (dudua99 fork bot sync of dev 5d32e38bf, fetchable by sha).
Built kernel (--target-os windows, product) + gen_snapshot ELF with DWARF; call graph from disassembly; return-address spacings of the report
match exactly ONE chain: _RegExp.firstMatch <- DateTime.parse <- DateTime.tryParse (ret diff 0x10c) <- PluginCalendarAdapter._fromPluginPayload <- PluginCalendarAdapter._load (ret diff 0x366).
scripts: wip/fix-regex8514 (chain.py, chain2.py) - next push
next: read PluginCalendarAdapter, find why _load loops/parses so long; reproduce with a test; fix on fix/regex-main-isolate-8514
heartbeat: 2026-12-30T08:53:58Z
done: test 93da73b15 (fails on dev: 90000 parses for 300 requests), fix 65dd87f89 on fix/regex-main-isolate-8514 (single-flight + trailing reload in CalendarCubit.refreshPluginEvents); calendar_cubit_test 83/83
next: related suites branch vs base, analyze/format/ui_lint, merge-tree vs open PRs, BODY/VERDICT
done: prbody/regex8514-fix 7ccf4e9 (READY, branch fix/regex-main-isolate-8514 @ 8d9ef12f5) 2026-12-30T09:05:30Z
