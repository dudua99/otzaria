claim: 2027-01-01T08:27:03Z fix-speed66 by worker 00-C
item: speed66 perf per notes/jan01.md (copy and export of a long selection, with commentaries). Base: head of #8678 (perf/round-0101). Branch perf/copy-0101
instructions: notes/jan01.md speed43-45 rules + speed64-66, WORKER.md, FIX.md
next: read older TABLE.tsv (copy/export related), set up flutter, counting test
heartbeat: 2027-01-01T08:34:06Z
done so far:
- base origin/perf/round-0101 @ 35ffe1b87, branch perf/copy-0101 (local)
- speed42 (prbody/speed42-fix) already fixed print/Word export with commentaries (_buildPrintBlocks batching); copy not measured there
- synthetic bench test/zz_scratch/speed66_bench_test.dart: buildSelectedTextCopy 200 lines x 6 anchors: 103 ms markers shown, 36 ms hidden
- library v44 DB downloaded to /tmp/lib/seforim.db (v44-20261218123905)
next: break down where copy time goes (sliceHtmlLinesBySelection / _selectionSourceLine repeats), counting test
heartbeat: 2027-01-01T08:50:58Z
wip: wip/fix-speed66 70b718266 (test 5985bb266, fix 70b718266 on perf/round-0101 35ffe1b87)
done so far:
- root cause: CopyUtils.applyCopyPreferencesForClipboard serialized the processed HTML and re-parsed it (_extractVisibleTextFromHtml) only to compare visible text; now visible text comes from the parsed tree
- differential check: 247,062 real v44 cases identical base vs branch
- bench (SA OC real data, median of 7): 200 lines markers shown 82->69 ms; 1000 lines 440->409 (one core 577->464); markers hidden = noise
running: related tests (31 files) branch vs base, logs /tmp/lib/rel_*.log (re-run: flutter test -j 2 <files importing copy_utils/selected_text_copy/...>)
next: analyze/format/ui_lint, merge-tree vs open PRs, TABLE.tsv + BODY/VERDICT, prbody/speed66-fix
done: prbody/speed66-fix 93b96d73e (READY, branch perf/copy-0101 @ 4b23fa158, wip 9b425c440) 2027-01-01T09:04:38Z
