# btn-search5 — a search never waits for the indexing commit; then the lower priority is safe (24.12 22:40, coordinator)

Follows prbody/btn-search3-qa (READ its VERDICT.md, sections 3, 7 and "Files"). Engine otzaria_search_engine e5b040a (v7.6.2, base branch `main`) + Otzaria/tantivy branch `otzaria-0.27` 08766af6. The new engines of
KleiKodesh (SeforimSearchEngine / SeforimSemanticSearch) are not touched.
State: lower priority of the indexing threads is a clear win (scroll -15%, open book -41%, typing -51% on one core), but a search that arrives during a commit waits 19 s instead of 3 s when the UI thread is 100% busy.

## Why NOT "restore normal priority during commit"
On Linux an ordinary user may only RAISE the nice value; lowering it back needs CAP_SYS_NICE / RLIMIT_NICE. Tests that run as root hide this. It would also keep today's 1.5-3 s wait. So:

## Step 1 — the root: commit must not lock out the searches
`SearchEngine::commit(&mut self)` takes FRB's write lock on the whole engine for all of `writer.commit()` (1.5-3 s on one core), and every search is `&self` = read lock = waits. The reader does not need the writer.
- The writer behind its own Mutex (interior mutability), `commit(&self)`: FRB then takes the read lock and searches go on during the commit, on the snapshot from before it. `add_library_books` is already `&self`: read how it gets its writer
  (writer_mut / library_indexing) and use the same way, not a second one.
- Go over the other `&mut self` writes the app calls while indexing (add_documents_batch, upsert*, delete*, rollback, set_bulk_indexing, open/close_index_writer): which of them can hold the lock for more than ~20 ms? Change only those that do; list the rest with a measured time.
- Order inside commit stays: writer.commit → reader.reload → retain_current_snapshot → highlight_cache.clear. A search that runs across the reload must see either the old snapshot or the new one, never a mix, and must not put old-snapshot results
  into a cache after it was cleared: check page_cache / grouped_cache / plan_cache / term_cache / highlight_cache one by one (by snapshot key?), and write a test that fails if stale results stay cached.
- Two writers at once (commit against add/delete/close/clear/rollback): the same order as today, no deadlock (one lock order, written in one comment), no lost documents. close while a commit runs: waits, as today.
- The public Dart API does not change (FRB regenerate; `commit` stays async; check that nothing in the app relied on the exclusive lock, e.g. a delete + commit + search that expects its own change: after `await commit()` a search must see it).
- Test first: a search issued 50 ms into a commit returns in the time of a normal search (today 1.45 s at UI 0%); then the fix.
## Step 2 — the priority patch on top
PATCH files of prbody/btn-search3-qa, unchanged. qa_inversion (UI 0/50/100%) must show: search wait during commit about equal to a search with no commit, base and patched. The commit itself may take longer when the UI is busy: that is the intention.
Then again, interleaved, one core and weak: scroll, open book, find-ref, library search during "index now" (qa3_test.dart). The library search numbers were too noisy: use >= 10 searches a side, and say how many overlapped a commit.
## Step 3 — equality
The same documents / terms / 200 searches (tests/qa_index_equality.rs), app-like writer with searches running all the time in parallel; kill -9 during a commit → the index opens and is equal to the last commit.
Run the tests as an ordinary user too, not only as root (setpriority).
All engine tests, clippy, fmt; the CI variants with `--locked` as far as possible.
Deliver: PATCH-tantivy.diff, PATCH-otzaria_search_engine.diff (separate commits: step 1, step 2), BODY-tantivy.md, BODY.md (Hebrew, short, first what the user sees). Result prbody/btn-search5-fix. No PR, no comments. Push scenario, scripts and each finished TSV to wip before any run > 10 minutes.
