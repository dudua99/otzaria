lists_scale_test.dart.txt: copy to test/zz_local/lists_scale_test.dart, then
N=1000 TAG=<side>-<run> taskset -c 1 flutter test test/zz_local/lists_scale_test.dart | grep ^ROW
columns: ROW tag op N run total_ms max_ui_gap_ms (1 ms periodic timer)
results.tsv: dev 794e94faf vs perf/lists-0101 c42ed7603, 3 alternating runs x 6 ops, one core
