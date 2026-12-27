eng99 scout probe files (copy to test/eng99/ of upstream/dev e34af2750)
run: flutter test test/eng99/build_index_test.dart (ENG99_ROOT with library/seforim.db = v44)
env note: flutter test needs the zstd codec under the production name (as CI library-streaming-probe.yml does):
  ln -s /lib/x86_64-linux-gnu/libzstd.so.1 <dir>/libzstandard_linux_plugin.so; LD_LIBRARY_PATH=<dir>
  without it every line_content row is unreadable and the index job stops with "too many damaged rows in seforim.db".
results: eng99_results.tsv (queries_test + inbook_test), build_index.log (full v44 index: 9:01, 1.8 GB)
