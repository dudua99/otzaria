NOT READY
REGRESSION (priority inversion, the coordinator decides): one core, the UI thread busy: a library search that arrives during a commit waits 19.0 s with the patch instead of 3.0-3.2 s (UI 100% busy) and 3.4-3.6 s instead of 2.2-2.3 s (UI 50% busy); with nobody busy it is equal (1.46 vs 1.45 s). Everything else measured is better or equal. Two required corrections are already applied in the PATCH files here (nice-19 raise, tantivy nightly fmt).

QA of prbody/btn-search3-fix (written by 99-U9) by 99-U8, 24.12 18:05-20:30Z, cloud container, 4 cores, Linux.
Real build: otzaria_search_engine e5b040a + PATCH-otzaria_search_engine.diff, Otzaria/tantivy otzaria-0.27 08766af6 + PATCH-tantivy.diff pinned by git rev (file:// clone, so `build_info` passes), put into the app (upstream/dev 50143c7e2) by a local `dependency_overrides: path:` (not committed). Base for every comparison: e5b040a built from source the same way (one comment line added so the hook builds it instead of downloading the precompiled binary). Patched libsearch_engine.so imports setpriority, the base one does not.

## 1. Which threads are lowered (from /proc/<pid>/task/*/stat, every 2 s, 5 launches a side, m1/nice-*.txt)
Patched: thrd-tantivy-index*, merge_thread_*, segment_updater, otzaria-prepare-* at nice 10, and docstore-compressor-thread at 10 (not hooked: spawned by the indexing thread, Linux inherits nice).
Every other thread at 0 in both builds: otzaria (UI/platform), io.flutter.raster, io.flutter.io, DartWorker, dart:io *, tokio-rt-worker, thread-tantivy-* (reader side), gmain, gdbus, llvmpipe-*. otzaria:disk$* (GLib) at 19 in both builds. Base: all of them at 0.
Windows: a new thread does not inherit the priority, so docstore-compressor-thread stays NORMAL there (not hooked by thread_start). It used 0.2% of the process CPU here (1.0 s of 455 s): negligible, noted only.

## 2. Real app, interleaved base/patched (qa3_test.dart: scroll 800 lines of ברכות while "index now" runs, then open בראשית, type in find-ref, library search; cold + 1 warm each launch; median [min..max])
One core, no quota (5+5, m1/summary.txt):
| action | base | patched | |
|---|---|---|---|
| scroll, cold | 15,941 [15,756..15,981] ms | 13,484 [13,282..13,904] | -15% |
| scroll, warm | 15,368 [14,748..15,607] | 13,462 [12,971..13,523] | -12% |
| open book, cold | 591 [290..818] | 347 [331..490] | -41% |
| open book, warm | 364 [273..661] | 321 [293..331] | -12% |
| find-ref typing, cold | 469 [300..773] | 231 [195..394] | -51% |
| find-ref typing, warm | 442 [297..552] | 275 [221..370] | -38% |
| library search to the first result card, cold | 679 [642..2,056] | 1,166 [547..2,406] | +72%, ranges overlap |
| library search, warm | 1,735 [1,300..4,583] | 2,724 [896..6,810] | +57%, ranges overlap |
Longest frame build is lower in every action (e.g. scroll cold 74 -> 53 ms, open book cold 114 -> 47 ms).
Weak, 40% of one core (4+4, mw/summary.txt):
| action | base | patched | |
|---|---|---|---|
| scroll, cold | 33,657 [30,378..38,403] | 28,673 [26,128..31,410] | -15% |
| scroll, warm | 28,076 [20,067..38,159] | 24,975 [24,310..27,505] | -11% |
| open book, cold | 969 [599..1,189] | 544 [384..630] | -44% |
| open book, warm | 556 [386..614] | 341 [198..696] | -39% |
| find-ref, cold | 634 [510..1,095] | 520 [344..1,086] | -18% |
| find-ref, warm | 380 [340..439] | 301 [233..345] | -21% |
| library search | 4 of 8 over the 45 s limit; found: 817..36,117 ms | 5 of 8 over 45 s; found: 10,673..15,080 ms | both unusable, see 6 |
Books indexed during the first scroll (weak): base 92-100, patched 49-82 (indexing yields to the UI, intended).

## 3. Priority inversion (the decisive finding)
Code: searches are `&self`, `commit`/`add_documents_batch`/`upsert`/`delete*` are `&mut self` behind FRB's RwLock, `add_library_books` is `&self`. So a search waits only for a commit (the app commits every ~550 books: app logs "💾 commit אחרי N ספרים"). The commit waits for the indexing threads to flush their segments, and those now run at nice 10: when the UI thread wants the core, the commit gets ~1/10 of it.
Measured (tests/qa_index_equality.rs qa_inversion / qa_search_load, release, `taskset -c 0`, real v44 books, a "UI" thread at nice 0 with the given load, RwLock like FRB; harness.txt):
| UI load | commit, base | commit, patched | search issued 50 ms into the commit waits: base | patched |
|---|---|---|---|---|
| 0% | 1,500 ms | 1,509 | 1,452 | 1,459 |
| 50% | 2,272 / 2,337 | 3,646 / 3,448 | 2,224 / 2,299 | 3,596 / 3,398 |
| 100% | 3,054 / 3,226 | 19,145 / 18,983 | 3,020 / 3,192 | 19,102 / 18,942 |
Searches every 0.5 s while the app-like loop indexes (40 searches): median better with the patch (UI 50%: 2-3 vs 7-11 ms), worst one worse (UI 50%: 1,389-1,502 vs 1,168-1,283 ms; UI 100%: 3,636-4,499 vs 1,624-1,710 ms).
In the app: commits during the series, base 254-1,259 ms (1 core) / 589-4,095 (weak), patched 652-2,963 / 805-2,518 (m1/commits.txt, mw/commits.txt). The in-app search numbers above are too noisy to show it on their own; only 1 of 10 one-core searches overlapped a commit (patched, 6.8 s).
Smallest remedy I see (NOT implemented, needs the author): restore normal priority of the writer threads for the duration of `SearchEngine::commit` (the only call a search waits for). thread_start can record each thread's id (Linux/Android gettid, Windows a duplicated handle, macOS pthread) in a registry of the engine; commit() raises them, commits, lowers them again. The qa_inversion test then must show patched = base at UI 100%. Alternative: leave thrd-tantivy-index* (the flush) at normal priority and lower only prepare/merge/updater — smaller gain, would need the same measurement.

## 4. Whole indexing with nobody at the computer (1 core, 300 s, mi/)
base 17 -> 1,960 books (1,943), patched 17 -> 1,956 (1,939): -0.2%. One pair only (5 min a side).

## 5. Same documents (tests/qa_index_equality.rs, first 2,000 books of v44, app-like writer: 40 books per commit, merges on)
Both 1,080,249 docs; multiset hash of every stored document equal; terms + doc_freq of all 9 indexed fields equal (filePath, lineEdge, lineEdgeBold, text, textBold, textBoldVocalized, textVocalized, title, topics); 200 of 200 searches (search_exact, 500 results) equal, all non-empty. Build 42.0 s base / 41.5 s patched.

## 6. Found on the way (pre-existing, both builds) -> btn-search4
On weak, a library search while indexing runs takes 10-45+ s or does not finish within 45 s (9 of 16 samples); the commit is not the cause in most of them (mw/overlap.txt). Also on one core a base search with no commit took up to 4.6 s.

## 7. Corrections applied here (required)
a. nice 19 raise: `setpriority(PRIO_PROCESS, 0, 10)` is absolute. In a process already at nice 19 with CAP_SYS_NICE (root; `nice -n 19` + root) it RAISES the indexing threads above the rest of the app. The worker's own tests fail under `nice -n 19` as root (left 10, right 19: checks/se-test-mock.log). Fixed: set 10 only when getpriority(PRIO_PROCESS, 0) < 10. Tests pass at nice 0 and at nice 19.
b. tantivy CI runs `cargo +nightly fmt --all -- --check`: the new test in index_writer.rs failed it (checks/tv-fmt-nightly.log). Formatted with nightly rustfmt; clean now.
c. Added tests: Windows (GetThreadPriority == -1 inside, 0 outside; prepare pool thread -1) and macOS/iOS (qos_class_self == UTILITY inside, != outside). Both compile (windows: `cargo test --lib --target x86_64-pc-windows-gnu --no-run` OK); NOT run (Wine crashed at start here; no macOS).

## 8. Tests and checks
engine (patched, tantivy pinned to the patched commit): `cargo test --all-targets --no-fail-fast` 1,274 passed, 0 failed, 42 ignored; `--features semantic-mock` 1,642 passed, 2 failed (= finding 7a, before the fix), 48 ignored; `cargo fmt --check` clean; `cargo clippy --all-targets` and `--features semantic-mock`: no error (2 dead-code warnings in lib test, not in the patch). `cargo check --lib --target x86_64-pc-windows-gnu` OK; aarch64-linux-android and aarch64-apple-darwin NOT checked (zstd-sys build script needs a cross C compiler, none here).
tantivy (patched): `cargo test --lib --workspace` 2,031 passed, 0 failed, 8 ignored (test_thread_start_runs_in_every_writer_thread ok); `cargo clippy --all-features --workspace` OK; nightly fmt clean after 7b.
Not done: macOS/iOS runs, Android device, Windows run, the `--locked` CI variants (the local pin changes Cargo.lock).

Files: PATCH-otzaria_search_engine.diff, PATCH-tantivy.diff (final, with 7a-7c), BODY.md (engine PR), BODY-tantivy.md, harness.txt, qa_index_equality.rs (local QA tests, not for the PR), m1/ mw/ mi/ (series, TSV, logs, nice tables), trial/ (scripts: series.sh, threads.sh, nice_table.py, summ.py, commits.py, overlap.py, qa3_test.dart), checks/.
No PR, no comments. WIP history: wip/qa-btn-search3.
