# btn-search5 qa — a search never waits for the indexing commit (25.12 00:45, coordinator)

NOT by 99-U7 (the author). Read prbody/btn-search5-fix (VERDICT, BODY, BODY-tantivy, both PATCH files, harness/) and prbody/btn-search3-qa. Engine branch: wip/fix-btn-search5-engine (base otzaria_search_engine e5b040a 7.6.2).
They will go out as TWO engine PRs, so judge them apart: step 1 alone (`commit(&self)`, no tantivy change) and step 2 (thread priority, needs the tantivy patch). This is concurrency code: an error here = a lost or wrong search result, or a freeze. Doubt = NOT READY.

## Step 1, by reading and by test
1. Deadlock: draw every lock (FRB engine RwLock, WriterSlot, term/plan/highlight/page/grouped caches, RetiredSnapshots, any Mutex inside tantivy that commit takes) and every place that takes two. Writer-preferring RwLock: a waiting `&mut self` call blocks new `&self` searches while a commit holds the shared lock → which `&mut self` calls does the app make while indexing, and can one of them come from the SAME async chain that waits for the commit?
2. Is a `Searcher` always one snapshot through a whole search, including paging (page 2 after a commit), grouped results, highlights, counts? Compare page 1 + page 2 across a commit with dev: no missing and no doubled result that dev does not have too.
3. `RetiredSnapshots` keeps 8: what happens with 9 commits during one long search? (stale result stored = memory only, or served?)
4. Close / delete / replace of the index while a commit runs: `close_index_writer`, dispose of the engine, deleting the index folder on Windows (open files), "rebuild index", library update. All of them today wait for the commit through the write lock. Do they still? A dropped engine with a commit in flight?
5. The app: every place that relied on "nothing runs during commit": isolates, `IndexingRepository`, `TantivySearchEngine` wrapper, semantic index. grep + read, list them.
6. Is `commit` ever called twice at once by the app now (autocommit timer + end)? Before: queued by the lock.
7. Regenerated FRB code: regenerate yourself with 2.13.0 and diff = empty.
## Step 2
8. Only the indexing threads get the lower priority: prove that no search thread, FRB pool thread or rayon global pool thread runs `lower_current_thread_priority` (Linux: read /proc/self/task/*/stat nice of every thread during indexing + search, twice: the first search after indexing started, and after indexing ended). A thread pool that is shared with searches = NOT READY.
9. Indexing with no user activity: the same speed as dev (books per minute, 5 interleaved runs, normal and weak).
## Always
10. Your own equality run on another range of books than the author (e.g. 1,000 books from the middle + 500 personal books with updates and deletes), searches in parallel; kill -9 during a commit x5.
11. `cargo test --all-targets`, clippy, fmt for step 1 alone (with --locked) and for 1+2. ThreadSanitizer or loom if it can be set up in < 30 min; if not, a stress test of 10 min: 3 searchers + writer + commits + close/open.
Result prbody/btn-search5-qa: VERDICT.md with a separate line for each step (STEP1: READY / NOT READY, STEP2: READY / NOT READY), PATCH-step1.diff, PATCH-step2.diff, PATCH-tantivy.diff, BODY-step1.md, BODY-step2.md, BODY-tantivy.md: Hebrew, short, no internal unit names (btn-..., qa names), `Refs Otzaria/otzaria#1692`. No PR, no comments.
