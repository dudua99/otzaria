READY
NEEDS LIBRARY MERGE: (1) Otzaria/tantivy branch otzaria-0.27 @ 08766af6 + PATCH-tantivy.diff (IndexWriterOptions::thread_start, BODY-tantivy.md); (2) Otzaria/otzaria_search_engine @ e5b040a (v7.6.2) + PATCH-otzaria_search_engine.diff + Cargo.toml [patch.crates-io] tantivy rev -> the merged commit of (1) (BODY.md); (3) app: only the otzaria_search_engine version bump, no lib/ change.
PARTIAL unit: section C (background indexing / search_feedback) done with one win; section A (in-book search in the real app) and B (rest of lib/search, 27,604 lines) NOT done — see "Left".
No app branch: the cause is in the engine (notes/btn.md 5: "fix it THERE"). perf/indexing-btn-search3 was not pushed (no commits). No PR, no comments by the worker.
PR title (engine): ביצועים: אינדוקס ברקע מפנה את המעבד לממשק — עדיפות נמוכה לחוטי האינדוקס

## The finding (section C)
The engine's indexing threads (tantivy `thrd-tantivy-index*`, engine `otzaria-prepare-*`) run at normal priority; nothing anywhere lowers them (no setpriority/SetThreadPriority/QoS in engine, tantivy or app). Economy (automatic on <=4 cores) cuts them to 1+1 threads only.
Thread CPU in 81 s of scrolling while startup indexing ran (weak 40%): thrd-tantivy-index 8.8 s + otzaria-prepare 3.3 s vs the UI/platform thread 6.8 s. lib/indexing itself yields between books (endOfFrame) and costs little (DartWorker 0.4-0.7 s).

## Numbers (real app, Linux profile, v44, scroll 800 lines of ברכות by wheel, probe 68c650bb3, dev 321f6da86; median [min..max])
A = prebuilt index (no indexing), B = startup indexing running (StartIndexing on an empty index, as the user's "index" button), C = B + the engine threads reniced (simulates the patch on Linux exactly: same threads, same call).
| profile | A | B | C | max_build B->C | books indexed during the scroll B->C |
|---|---|---|---|---|---|
| 1 full core, no quota, nice 10 (5/5/2) | 13,574 ms | 17,762 [16,532..22,040] | 14,362 [13,991..14,764] (-19%) | 94 -> 84 ms | 80 -> 40 |
| weak 40% quota, nice 19 (5/5/3) | 16,561 | 40,126 [37,736..44,793] | 31,271 [29,148..34,278] (-22%) | 200 -> 101 ms | 96 -> 49 |
Idle 40 s, nothing pressed, indexing (1 core, nice 10), 3 interleaved pairs: B 435/273/439 books, C 410/281/431 (-6%, +3%, -2%: noise). Indexing slows only while the user acts (intended).
Under the 40% quota the cgroup is throttled as a whole once indexing used the quota, so priority helps less there; a real slow core is closer to row 1.
NOT measured: Windows (BELOW_NORMAL) and macOS (QoS UTILITY) — same mechanism, the coordinator should check one Windows weak PC (Task Manager: thrd-tantivy threads at "below normal"; scroll a book during "index now").
The patched engine itself was NOT built into the app here (C = renice of exactly those threads); `RENICE=10 bin/renice.sh` = what setpriority(PRIO_PROCESS, 0, 10) does in those threads.

## Equality
No data changes: the same documents are written by the same code; only the scheduling priority of the threads differs. The index of a run is not compared byte-for-byte (not needed: no code path in tantivy/engine reads the priority).

## Tests
engine: thread_priority::tests (2, new): pass; without the start_handler the pool test fails (left 0, right 10). `cargo test --lib -- library_indexing indexing_buffers indexing_parity thread_priority`: 35 pass 0 fail 6 ignored (base e5b040a + original tantivy: 33 pass 0 fail 6 ignored; +2 = the new tests).
tantivy: test_thread_start_runs_in_every_writer_thread (new) pass; `cargo test --lib indexer::` 166 pass 0 fail 2 ignored. fmt clean on touched files.

## Candidates looked at
| candidate | numbers | verdict |
|---|---|---|
| engine indexing threads at normal priority | scroll -19% / -22%, max build -11% / -50% | DONE (patches) |
| lib/indexing book loop yield | DartWorker 0.4-0.7 s / 81 s | fine |
| startup index checks (requiresManualReindex, hasUnindexedBooks) | in memory, once per launch | fine by code, not measured |
| search_feedback 10-min flush | file reads only with consent | fine by code |
| double TextBookLoaded per typed key (in-book search) | both emits needed (clear stale lines, then engine lines) | left: their line rebuilds are what btn-reader3 narrows; measure after it merges |
| clean-line cache when two books are searched in turns | section_search_utils.dart (closed by the note) | out of scope |

## Left (continue from here)
- Section A in the real app: open pane, key -> highlight, next/prev, clear, close, user regex, advanced, PDF; weak numbers.
- Section B: 80 files / 27,604 lines of lib/search not read (FILES.tsv lists lib/indexing + lib/search_feedback only).
- lib/indexing: indexing_repository.dart lines ~1010-2290 and 2480-3342 not read; 29 small files not read (no timers found by grep).
- How to reproduce: harness/ (s3_scroll_test.dart into integration_test/action_probe/, run_probe_local.sh = run_action_probe.sh with WEAK_QUOTA, series*.sh, renice.sh, threads.sh, summary.py). No-index cache: ~/.cache/otzaria-noindex/<release>/books -> symlinks to the real books, READY=db.
