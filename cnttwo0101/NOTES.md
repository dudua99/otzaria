cnttwo0101 tools (local only, never in a PR).
new: dev d568bacbf, flutter 3.50.4, index built with prbody/idxtime0101-fix:idx_time_test.dart (normal) from v41 seforim.db into <idx>; probe: test/zz_local/cnt_probe_test.dart with
  LD_LIBRARY_PATH=<dir with libzstandard_linux_plugin.so -> system libzstd.so.1>
  CNT_OUT CNT_DATA CNT_LIB(folder with seforim.db) CNT_INDEX(root whose 'library' subfolder is the index) CNT_QUERIES='a|b' CNT_ROUNDS CNT_LIMIT_S
old: tag 0.9.98.3+809, flutter 3.47.7, otzaria_search_engine 7.0.1 built with cargo build --release (default features), index = v41 release otzaria-library-index (Tantivy); CNT_INDEX = that folder.
