claim fix-speed38 by worker 00-B at 2026-12-31T21:23:05Z
instructions: notes/dec31.md section speed38 + notes/round29.md perf29 rules + FIX.md
plan: measure find-ref typing per letter (queries, time, discarded work, list builds) + Enter to first text; one core; snapshot of 100 queries before/after
2026-12-31T21:31:30Z wip: wip/fix-speed38 6109076
done so far: harness speed38/speed38_test.dart.txt (+probe.diff local) on dev b4d907044, v44 DB; dev1.tsv (6 queries letter by letter x3) + dev1.tsv.snap (104 queries)
finding: detectBooks sync on UI isolate 22-27 ms per letter for רמב"ם prefixes (58% of the query); 4-9 ms elsewhere
next: profile detectBooks for רמב"ם, look for waste that keeps results identical
2026-12-31T21:42:58Z heartbeat: measuring panel rebuilds per keystroke (test/zz_scratch/panel_count_test.dart = copy of find_ref_panel_view_test + ZZ count test, local)
