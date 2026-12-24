READY
Engine patch, two commits (PATCH-otzaria_search_engine.diff, git am): b565f12 step 1 "searches do not wait for a commit" (stands alone, no tantivy change) + 1d33398 step 2 = the priority patch of prbody/btn-search3-qa unchanged (needs Otzaria/tantivy thread_start = PATCH-tantivy.diff, unchanged). Clean engine branch: wip/fix-btn-search5-engine in dudua99/otzaria (base otzaria_search_engine e5b040a 7.6.2). Suggested PR title (engine): "חיפוש בזמן אינדוקס לא מחכה ל-commit; עדיפות נמוכה לחוטי האינדוקס".

btn-search5 by 99-U7, 24.12 20:35-22:45Z, cloud container, 4 cores, Linux, root (and as an ordinary user where noted).

## Step 1 — commit does not lock out the searches (root of the btn-search3-qa inversion)
- `index_writer: Option<IndexWriter>` -> `WriterSlot { RwLock<Option<IndexWriter>>, held: AtomicBool }`; `commit(&self)` locks the writer for writing; `add_library_books` (already `&self`) locks it for reading (the same writer, not a second one); every `&mut self` call reaches it through `get_mut` without locking. One lock order, written in the WriterSlot comment: FRB engine lock, then the writer lock; nothing takes the engine lock while holding it, nothing locks it twice on one thread (`book_number`, called inside add_library_books, reads `held`, not the lock).
- commit order unchanged: writer.commit -> reader.reload -> snapshot cleanup -> highlight_cache.clear; the writer lock is held to the end, so two commits reload in commit order. A lazily reopened writer is opened inside commit under the lock (as ensure_writer did).
- Caches, one by one: term_cache (key: searcher generation) and highlight_cache (key: generation + epoch check on insert) can never serve another snapshot; plan_cache stores only when the snapshot is still current (existing check; a race of microseconds leaves an entry that is never served and goes at the next commit). page_cache and grouped_cache stored results of the old snapshot when a search ended after the commit (never served, kept in memory): new `RetiredSnapshots` (last 8) — commit retires the snapshot it left, stores of it are refused. Test `a_search_ending_after_a_commit_caches_nothing_of_the_old_snapshot` FAILS without it (`old-snapshot page results stayed cached`, left 1 right 0) and passes with it.
- Other `&mut self` writes the app calls while indexing (qa_mut_calls, one core, 200 books pending): delete_documents_by_file_paths(40) 0.09 ms, add_documents_batch(1 empty-book marker) 0.03, upsert_documents_batch(1) 0.01, open_index_writer 0.9 (held: 0.00), set_bulk_indexing 0.00, close_index_writer 0.10, rollback 408 ms (only on cancel: indexing_repository.dart:1882) -> none changed.
- FRB: regenerated with flutter_rust_bridge_codegen 2.13.0 (frb_generated.rs = shared lock for commit; Dart: `sse_encode_Auto_RefMut_...` -> `sse_encode_Auto_Ref_...`, doc comment, the generator's ignored-functions comment line). Public Dart API unchanged (`Future<void> commit()`). The app awaits every commit before the next indexing call (indexing_repository.dart:149,194,2581,2909) and nothing relied on the exclusive lock; after `await commit()` a search sees the change (test).
- Known, unchanged: another `&mut self` call that arrives during a commit (e.g. set_magic_dictionary_path) still waits for it, and searches queued behind that call wait too, as today.

## Measurements (engine, release, `taskset -c 0`, v44 books, "UI" thread at nice 0 with the given load; B = e5b040a, F = step 1, P = step 1+2; interleaved, 2 reps; m/inv.log, m/load.log)
qa_inversion — a search issued 50 ms into a commit of 300 books, wait (commit):
| UI | B | F | P |
|---|---|---|---|
| 0% | 1,786 / 1,514 ms (1,833 / 1,559) | 14 / 14 (1,841 / 1,510) | 6 / 6 (1,920 / 1,613) |
| 50% | 3,467 / 2,435 (3,516 / 2,478) | 20 / 14 (3,235 / 2,384) | 6 / 6 (3,323 / 3,403) |
| 100% | 3,388 / 3,670 (3,421 / 3,704) | 21 / 18 (3,268 / 3,939) | 10 / 15 (21,646 / 24,506) |
Search wait during a commit ~= a search with no commit (search_idle 1-6 ms) in F and P at every load. The P commit at UI 100% takes 21-25 s: intended (the indexing yields), no search waits for it. As an ordinary user (tester, uid 30033), P, UI 100%: commit 25,128 ms, search 19 ms.
qa_search_load — 40 searches, one every 0.5 s, while the app-like loop indexes (40 books + commit), median / p90 / max:
| UI | B | F | P |
|---|---|---|---|
| 50% | 11/23/1,227 ; 8/22/1,831 | 8/16/19 ; 9/16/19 | 3/8/12 ; 4/8/13 |
| 100% | 11/45/1,909 ; 10/36/2,123 | 11/16/29 ; 10/17/29 | 6/8/20 ; 7/9/11 |
Books indexed in those 20 s: B 160, F 120-160, P 120.

## Real app (step 2 check), interleaved B/P, one full core (cpuset 0, no quota; raster outside), qa3_test.dart while "index now" runs; 5+5 launches, cold + 1 warm each; median [min..max] content ms (m1/summary.txt)
Apps: perf/action-probe-btn f1509e686 + local `dependency_overrides: path:` (not committed); B = engine e5b040a built from source (one comment line), P = step 1+2 with tantivy+thread_start (file:// git pin). P's libsearch_engine.so imports setpriority, B's does not. Flutter 3.50.1.
| action | B | P | |
|---|---|---|---|
| scroll 800 lines, cold | 17,095 [16,394..21,676] | 14,121 [13,871..14,530] | -17% |
| scroll, warm | 16,734 [14,933..17,795] | 13,631 [13,287..14,388] | -19% |
| open book, cold | 444 [371..678] | 395 [307..439] | -11% |
| open book, warm | 422 [359..870] | 382 [321..420] | -10% |
| find-ref typing, cold | 547 [370..579] | 341 [289..426] | -38% |
| find-ref typing, warm | 395 [310..503] | 345 [226..358] | -13% |
| library search to first card, cold | 951 [747..2,128] | 1,156 [879..1,662] | +21%, ranges overlap |
| library search, warm | 1,502 [643..12,244] | 762 [633..1,764] | -49% |
10 library searches a side; 0 of 20 overlapped a commit (the app commits at ~550-760 books, the scenario searches at 750-1,100 books; m1/overlap.txt, m1/commits.txt): in the app this scenario does not reach the commit wait, so the engine tests above are the proof for it. The slow base samples (12.2 s, 4.7 s) had no commit: pre-existing, btn-search4's area. App commits: B 444-2,133 ms (7), P 815-2,196 ms (5).

## Step 3 — equality
- 2,000 first books of v44, app-like writer (40 books a commit, merges on): B qa_build (no searches) vs P qa_build_searching (a thread searching all the time through the engine lock as FRB takes it: 4,694,769 searches during the build): both 1,080,249 docs, multiset hash of every stored doc equal, terms + doc_freq of all 9 indexed fields equal, 200/200 searches equal, all non-empty (m/eq.log).
- kill -9 during a commit (P, 400 books, searches in parallel, kill 0.05 / 0.4 / 0.9 s after BEGIN of commit 6): 0.05 and 0.4 s killed inside commit 6 -> the index opens and equals a clean build of the 200 books of commit 5 (docs, doc hash, 9/9 fields, 200/200 searches); 0.9 s came after commit 6 ended -> equals the 240-book build (m/kill9.log).

## Tests and checks
- New: a_search_is_not_held_up_by_a_commit (commit paused by a test hook while it holds the writer; a search through an FRB-like RwLock returns the pre-commit snapshot; after the commit the new line is found; with commit(&mut self) it cannot compile: FRB would take the write lock), a_search_ending_after_a_commit_caches_nothing_of_the_old_snapshot (fails before), commits_writes_and_searches_at_once_lose_nothing (2 commit threads + writer + searcher, no deadlock, no lost doc).
- step 1+2 (tantivy patched, file:// git pin, local only): `cargo test --all-targets --no-fail-fast` 1,277 passed, 0 failed, 48 ignored (42 + the 6 local qa_* tests); `--features semantic-mock`: lib 1,412 passed + 9 failed with "No space left on device" (the container's disk allowance ran out), the 9 rerun: pass (user_regex 62/62); integration targets 225 passed, 0 failed. `cargo clippy --all-targets --features semantic-mock`: no warning outside the local qa file; `cargo fmt --check` clean; `cargo check --lib --target x86_64-pc-windows-gnu` OK.
- step 1 alone with `--locked`: `cargo test --locked --lib` 1,222 passed, 0 failed; `cargo clippy --locked --all-targets` only the 2 pre-existing dead-code warnings. (step 2 cannot be --locked before the tantivy rev bump.)
- As an ordinary user (not root): thread_priority + search_concurrency tests pass, also under `nice -n 19`.
- tantivy patch unchanged from prbody/btn-search3-qa (its tests/clippy/nightly fmt there); not re-run here.
Not done: macOS/iOS, Android device, Windows run (compile only), the in-app series on the weak profile (40% of a core): not run in this unit (time); btn-search3-qa measured scroll/open/find-ref on weak with the same priority patch, and the library search there is unusable on both builds (pre-existing, btn-search4).

Files: PATCH-otzaria_search_engine.diff (2 commits), PATCH-tantivy.diff, BODY.md (engine PR, Hebrew), BODY-tantivy.md (unchanged), harness/ (qa_index_equality.rs = the btn-search3-qa harness + qa_mut_calls + qa_build_searching, commit through the shared lock; scripts), m/ (logs, TSV). No PR, no comments. WIP history: wip/fix-btn-search5.
