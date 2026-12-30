# all8440 measurement harness (not for a PR)
See prbody/all8440-fix VERDICT.md. Engine tests need LD_LIBRARY_PATH with libzstandard_linux_plugin.so -> system libzstd (the reader isolates load it by that name).
Index: test/all8440/idx_build_test.dart (IDX_DB, IDX_DIR=<root>/library). A: dist_test.dart (A8440_DB, A8440_SHARD/S). B: run_cost.sh <limit> <tsv> [cpus]. C1: parts_test.dart. C2: engine_test.dart / engine_gap_test.dart.
