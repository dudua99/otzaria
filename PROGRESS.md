# qa-size-growth WIP (99-U8)
Branch under test: perf/compact-library-after-delta @30bcd4834 (base upstream/dev 321f6da86).
Setup: Flutter 3.50.1; apt-get install libgtk-3-dev (atk for super_native_extensions); worktrees /tmp/w/br and /tmp/w/base.
Review so far:
- fullDbSizeProbe -> probeZstdFrameContentSize catches everything and returns null (timeout 8 s): no new failure path, at most +8 s before the steps when the network is bad.
- The first zstd frame header of the full DB holds the whole DB size: v44 part-000 says 4,441,571,328 = the decompressed file (checked).
- VACUUM may renumber rowids of rowid tables without INTEGER PK (19 tables in schema 7: link_anchor, link_range, line_alt_toc, book_* ...). The updater's logical hash orders by id/all columns, the applier uses rowid only on the PATCH tables, and the app's lib/ reads no rowid of library tables -> harmless.
Data: v42 fresh (release v42-20261206004418), patch-v42-v43 (v43-20261212161059), patch-v43-v44 (v44-20261218123905), all by exact name.
Harness: qa_sg_chain_test.dart (copy into test/_qa/ of the branch): SG_DB SG_DIR SG_STEPS="42-43,COPY:<swollen>,C,43-44".
