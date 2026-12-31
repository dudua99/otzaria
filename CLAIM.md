claim fix-speed38 by worker 00-B at 2026-12-31T21:23:05Z
instructions: notes/dec31.md section speed38 + notes/round29.md perf29 rules + FIX.md
plan: measure find-ref typing per letter (queries, time, discarded work, list builds) + Enter to first text; one core; snapshot of 100 queries before/after
2026-12-31T21:31:30Z wip: wip/fix-speed38 6109076
done so far: harness speed38/speed38_test.dart.txt (+probe.diff local) on dev b4d907044, v44 DB; dev1.tsv (6 queries letter by letter x3) + dev1.tsv.snap (104 queries)
finding: detectBooks sync on UI isolate 22-27 ms per letter for רמב"ם prefixes (58% of the query); 4-9 ms elsewhere
next: profile detectBooks for רמב"ם, look for waste that keeps results identical
2026-12-31T21:42:58Z heartbeat: measuring panel rebuilds per keystroke (test/zz_scratch/panel_count_test.dart = copy of find_ref_panel_view_test + ZZ count test, local)
2026-12-31T22:10:12Z heartbeat: candidate 1 = find_ref_panel rows rebuild on every letter (9 ListTiles/~710 of 844 widgets per key); test + fix written locally on perf/findref-3112 (not pushed yet)
2026-12-31T22:31:02Z heartbeat: perf/findref-3112 pushed @ 6cb4753ef (test ee621922e + fix). next: related tests branch vs dev (8 files), analyze/format/ui_lint, merge-tree, snapshot unchanged (panel only), BODY/VERDICT/TABLE
2026-12-31T22:41:03Z done: prbody/speed38-fix e356696 (branch perf/findref-3112 @ 6cb4753ef, wip 1cec2f4)
