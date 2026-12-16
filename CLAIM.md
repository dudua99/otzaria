2026-12-16T13:23:32Z worker 00-B: fix 7584f (find-ref whole word before prefix) per FIX.md + notes/7584f.md
wip: wip/fix-7584f (none yet)
instructions: FIX.md + notes/7584f.md
done so far:
- claimed
next: setup + reproduce on dev with library v43
2026-12-16T13:32:01Z progress:
done so far:
- Flutter 3.50.1 in /root/flutter; seforim.db v43 (v43-20261212161059 parts 000+001, zstd) decompressed; apt libgtk-3-dev etc. for the super_native_extensions build hook (rust 1.99 via rustup)
- probe: test/zz_probe/probe_test.dart (copy of test/find_ref/find_ref_toc_batch_real_db_benchmark_test.dart setup + worker.getBookAcronymCache alias rules), run with OTZARIA_BENCH_DB, PROBE_Q (queries file), PROBE_OUT
- titles v43: 3822 'לבושי שרד על שלחן ערוך אורח חיים', 8606 'לבוש החור אורח חיים'
next: run probe on dev for the 3 queries, find the comparison in find_ref_ranking.dart
