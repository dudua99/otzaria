# btn-search3 qa — indexing threads at a lower priority (24.12, TOP PRIORITY: the owner's "nothing in the background that takes the whole CPU")
Rules: notes/round24.md + notes/btn.md, QUALITY FIRST. NOT by the session that wrote btn-search3. No PR, no comments, no workflow runs in Otzaria repositories.
Read prbody/btn-search3-fix (VERDICT, BODY, BODY-tantivy, both PATCH files). The coordinator read both patches: small, no objection.

## The gap this unit closes
The numbers there are a simulation (renice from outside). The patched engine was never built into the app.
1. Build otzaria_search_engine e5b040a + PATCH-otzaria_search_engine.diff with a local path to Otzaria/tantivy otzaria-0.27 @ 08766af6 + PATCH-tantivy.diff, put it into the app (local override, never committed), and prove from /proc/<pid>/task/*/stat that exactly the indexing, merge, updater and prepare threads are at nice 10 and every other thread (UI, raster, Dart workers, search, FRB) is at 0.
2. Repeat the measurement with the real build, interleaved, at least 5+5 on one core without a quota and 4+4 on weak: scroll ברכות while "index now" runs; add three more actions in the same runs: open a book, type in find-ref, run a library search while indexing.
3. Priority inversion: does any of these actions wait for a lock, a commit or a writer thread that is now slower (search during a commit, personal book added while indexing, closing the app during indexing, the update of one book after a library update)? Measure those that do. Any action that becomes slower = report it, it decides.
4. Whole indexing with nobody at the computer: the same number of books per minute (the note's −6/+3/−2% is only 40 s) – at least 5 minutes a side.
5. Same documents: open both indexes, compare num_docs, the terms of 5 fields and 200 searches.
6. Tests: a Windows test of the same kind as the Linux one (GetThreadPriority == -1 inside, 0 outside) and a macOS one if it is one line (qos_class_self). Full `cargo test` of both repositories, cargo clippy/fmt as their CI does, and cargo check for every target you can (x86_64-pc-windows-gnu, aarch64-linux-android, aarch64-apple-darwin with --lib if possible).
Result: prbody/btn-search3-qa: VERDICT.md, the final PATCH-*.diff files and the Hebrew bodies for both PRs (Refs Otzaria/otzaria#1692), numbers from the real build only.
