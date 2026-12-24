# qa-size-growth WIP (99-U8)
Branch under test: perf/compact-library-after-delta @30bcd4834 (base upstream/dev 321f6da86).
Setup: Flutter 3.50.1; apt-get install libgtk-3-dev (atk for super_native_extensions); worktrees /tmp/w/br and /tmp/w/base.
Review so far:
- fullDbSizeProbe -> probeZstdFrameContentSize catches everything and returns null (timeout 8 s): no new failure path, at most +8 s before the steps when the network is bad.
- The first zstd frame header of the full DB holds the whole DB size: v44 part-000 says 4,441,571,328 = the decompressed file (checked).
- VACUUM may renumber rowids of rowid tables without INTEGER PK (19 tables in schema 7: link_anchor, link_range, line_alt_toc, book_* ...). The updater's logical hash orders by id/all columns, the applier uses rowid only on the PATCH tables, and the app's lib/ reads no rowid of library tables -> harmless.
Data: v42 fresh (release v42-20261206004418), patch-v42-v43 (v43-20261212161059), patch-v43-v44 (v44-20261218123905), all by exact name.
Harness: qa_sg_chain_test.dart (copy into test/_qa/ of the branch): SG_DB SG_DIR SG_STEPS="42-43,COPY:<swollen>,C,43-44".
Done (17:00Z):
- chain: v42 fresh 4,623,663,104 -> patch 42-43 (223 s, hash MATCH) = 4,792,991,744 (fresh v43 4,424,515,584 from the zstd header: x1.083 -> compaction triggers after ONE patch)
  -> writeCompactLibraryCopy + rename 11.5 s -> 4,424,450,048 (64 KB smaller than fresh v43) -> patch 43-44 (229 s, verifyFromHash+verifyToHash, MATCH) = 4,628,381,696 (fresh v44 4,441,571,328: x1.042, below the threshold).
- tabhash.py swollen43 vs VACUUM INTO copy: 47 tables + schema + 6 pragmas identical; 17 rowid tables without INTEGER PK keep their rowids (count/min/max/full rows).
Running: existing tests test/library_update test/migration/database test/empty_library on branch then dev (logs /tmp/w/t_br.log, t_base.log).
Not done yet: cuts (kill -9 / disk full / holder), weak timing + reader latency during the copy, speed of compacted vs swollen, end-to-end through applyDeltaPlan.

## 99-U1 continuation (2026-12-24T18:13:57Z)
- Rebuilt in a new container: chain v42 -> 42-43 (194 s, MATCH, 4,792,991,744) -> compact 10.1 s -> 4,424,450,048 (same bytes as U8's run). chain-u1.log.
- readbench.py swollen43 vs compact43, 12 rounds alternating order, 20 books, cold (fadvise DONTNEED) + warm: readbench1.json. Equal within noise (cold toc 110.8 vs 108.6, page 10.6 vs 9.8, commentary 18.8 vs 17.4 ms per 20 books; warm 86.2/2.03/3.21 vs 83.1/2.09/3.31).
- bookscan.py (3 biggest books, all lines + link count), 8 rounds: cold 240.0 vs 237.7, warm 183.8 vs 187.3 ms median.
- Running: qa_e2e_test.dart = the real chain through LibraryUpdateRepository.applyDeltaPlan (real gate, real disk space, fullDbSizeProbe = fresh size), 42-43 then 43-44.
- DONE 18:22Z e2e via applyDeltaPlan (e2e-u1.log): v42 -> 42-43: commit at 98 s, verifyDeferred, compact 10.5 s, size 4,623,663,104 -> 4,424,450,048 (x1.0000 of fresh v43), hash MATCH, no .new; 43-44 on the compacted file: hash MATCH, 4,628,381,696 (x1.0421), compact=false (below 1.08). Error log has no 'Library Update' line.
- Running existing tests br then dev (runtests.sh). Next: weak copy (qa_weak_test.dart under cgroup cpu 40% of 1 core + blkio 100 MB/s), cuts.
- DONE existing tests (t_br.log.gz / t_base.log.gz, -j 2): branch +1121 ~6 -6, dev +1114 ~6 -6; the same 6 failures on both (read-only/permission tests, container runs as root). +7 = the branch's new tests, all pass.
- DONE kill -9 of flutter_tester during writeCompactLibraryCopy at 1.68 GB of .new: source md5/size/mtime unchanged; the partial .new is 'not a database'; EmptyLibraryBloc.recoverOrphanedDbBackup(dir, onlyIfDbMissing: true) (what main.dart calls at startup) deletes it, seforim.db quick_check ok (cut-kill-u1.log).
- Running: disk full in the middle: tmpfs 7000m, swollen43 + patch 43-44 through applyDeltaPlan, diskSpaceProvider faked to 1 TB so the copy starts and hits ENOSPC.
- DONE disk full (e2e-diskfull-*.log; e2e-swollen-4344.log = swollen v43 + 43-44 stays 4,792,991,744 B, x1.079, no compaction), weak/normal copy timing (weak-*.log, weak.sh). Result: prbody/size-growth-qa READY.
