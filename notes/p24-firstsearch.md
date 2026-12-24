# p24-firstsearch — the first search after launch

Read notes/round24.md first (table of real timings: index first load p50 489 ms / p90 1,516 / worst 5,782; magic dictionary + lexicons p50 201 / p90 655 / worst 1,247). It is the longest wait in the app that is not a PDF.

Answer with measurements, in the real Linux app or in a test with the real files when possible (the index can be built over a few hundred books; the lexicons are the real ones):
1. What exactly happens between "the user presses Enter in the first search" and the first result: which files are opened, in which isolate, what is sequential although independent (index open, magic dictionary, lexical.db, smart-search model, facets, book titles)?
2. What is already warmed in the background after launch, and when? Is there a case in which the first search waits for something that nobody needed for this query (for example the magic dictionary when the option is off, or lexicons of a mode that is not selected)?
3. Is something loaded twice (once per window, per tab, per search type)? Is something parsed on the UI isolate (frames > 16 ms while it loads)?
4. A win is: independent loads run in parallel, a load that this query does not need is skipped, a double load is removed, parsing leaves the UI isolate. Not: a new cache on disk, a new setting, changes in ranking or in the engine package (Otzaria/otzaria_search_engine — write such findings in VERDICT.md under "engine").

Do not touch hunks of #8109, #8117, #7916, #8068, #8106 (open PRs about the index and find-ref). Result prbody/p24-firstsearch-fix.
