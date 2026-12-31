speed42 bench (local, never in the PR branch)
- DB: SeforimLibrary v44-20261218123905 seforim-schema7.db (sha256 parts verified against manifest), opened read-only by DbReadWorker.
- libzstandard_linux_plugin.so for flutter test: symlink to system libzstd.so.1 in a dir on LD_LIBRARY_PATH.
- run: cp speed42_bench_test.dart.txt test/zz_scratch/speed42_bench_test.dart;
  LD_LIBRARY_PATH=<dir> OTZARIA_BENCH_DB=<seforim.db> Z_REP=6 Z_OUT=out.tsv [taskset -c 0] flutter test test/zz_scratch/speed42_bench_test.dart
- serial = one awaited DbReadWorker.batched('linkContent') per link (dev); chunked = Future.wait of 64 (branch). Same chars read.
