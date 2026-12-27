# load27 - what is loaded, by whom, and who needs it (owner, 27.12)
The owner: "go again over every button and code segment; for everything that is loaded to the screen or in the backend, check why it is needed; no action it does for nothing, nothing that runs for nothing and loads the computer; and for each thing, how to make it faster."
Rules: notes/round24.md (what counts as a win, never-list) + notes/btn.md (budget, tool). The button round of 24-25.12 is done (rows btn-* in QUEUE.md): read the VERDICT of your area first and do NOT measure the same things again. This round starts from the LOADS, not from the buttons.

## The ledger (LOADS.tsv, the main product of every unit)
One line per load / job of the area: what (SQL statement, file read, HTTP call, isolate, JSON / HTML / regex parse, image decode, timer, stream listener, BLoC event, rebuild, native call) | asked by (file:line) | when (launch, idle, open, scroll, tab switch, hidden tab, close) | how many times in the scenario | ms and bytes | which thread | WHO USES THE RESULT (file:line) | verdict.
Verdicts: NEEDED NOW / NEEDED LATER (defer until it is shown) / DUPLICATE (the same answer was already in memory) / UNUSED (nobody reads it, or only a hidden screen) / TOO MUCH (columns, rows, bytes nobody uses) / TOO OFTEN (timer, listener, event that repeats without a change) / STAYS ALIVE (still runs after its screen is closed or hidden).
How: a local counter that is never committed (wrap the DB worker requests, File, HttpClient, Isolate.run, timers through a zone, BlocObserver) and take the creator from the stack. notes/win-hidden/ has the Windows probe, use the same idea. A claim "nobody uses it" needs proof: all readers by grep + a run without it.
For every NEEDED line that costs more than 5 ms on normal or 20 ms on weak: write how it can be faster (index, fewer columns, one query instead of N, a smaller parse, another thread) and measure the best idea.
Then implement the best 1-2 of the unit on one branch, a test that COUNTS. The rest goes to the ledger as "next", with numbers, so that nobody has to look for it again.

## Units (real library v44, a workspace with 15 text tabs + 2 PDF + a search tab, weak + normal)
- load-launch: from main to 60 s after the window is shown. Every read, every service that starts, everything that starts before the first frame and is not needed for it.
- load-hidden: background tabs, hidden panes, minimised window, other workspace: what still listens, rebuilds, reads or keeps a big object. Memory per hidden tab.
- load-reader: open a text book, scroll 200 lines, move between sections, switch to another tab and back. Queries per action, columns, HTML parse, links, notes, commentators.
- load-net: every network call and every periodic check (app update, library update, attached libraries, plugins, calendar, reports, connectivity). When, how often, what happens offline or behind a filter, repeats after an error. Known: official offers of attached libraries answer HTTP 404 again and again in real reports.
- load-library: library screen, book cards, preview, find-ref dialog, history, bookmarks.
- load-search: search tab at rest and while typing, facets, counters, highlights, indexing when there is nothing to index.
- load-pdf: ONLY the app's own code around the engine (outline, links, thumbnails, side pane, saved position). The engine is palmoni5's.
- load-tools: calendar, tools, notes, printing, settings: what is loaded when the tool is only registered but not opened.
- load-db: the SQL itself. Every statement of lib/ (grep) with EXPLAIN QUERY PLAN on v44: full scans, temp b-trees, missing index, SELECT of unused columns, N+1. A missing index that belongs to the library build = a patch note for SeforimLibrary, with the size it adds.
The plugins part and the Windows-only part are measured by the coordinator.

## Measured on Windows (coordinator, 27.12, profile build, clean profile, library v44). Do not measure again, start from here
- At rest, nothing updating: 0 frames in 4 s. No endless animation. Timers at rest: SessionContextSnapshot every 3 s (0.7 ms), nothing else worth touching.
- First launch: 102 delta manifests downloaded one after the other (37 s) although the library was already the latest; the start of indexing waits for it. FIXED: otzaria_library_updater#62; the app part (pass the local version, new pin) = row upd62-app after the merge. load-net: do not work on it.

## load-links - the links of Genesis (first unit of this round)
- Opening Genesis writes "Slow book links read" again and again: lines 2-62 = 2.7 s, lines 0-215 = 2.2 s, the same 0-215 again 3 s later = 2.3 s, all in the read worker (so every other read of the app waits behind it).
- Forward links are cheap (30-50 ms). The cost is `_loadInverseSourceRows`: 17,800 incoming links for 61 lines, 31,400 for 216 lines, 85% of them LINKER; each one joined to line, book, range, anchor, then copied to the UI isolate and turned into Link objects.
- Questions, in this order: (1) who uses the incoming rows when the links pane is closed and no word is clicked (marks in the text? counters? the context menu?). Every reader by file:line. (2) Why the same window is read twice, and why 2-62 and then 0-215. (3) Does the first text of the book wait for it (settleInitialWait)? How long until the text is shown and until the marks are shown? (4) Memory of 31,000 Link objects, and what is released when the tab is hidden.
- Directions: read the incoming rows only when something shows them; per line and not per window; a count instead of rows; a lighter first query (id, line) and details on demand; no second read of the same window. The result on screen must be the same. Check also Berakhot, Shabbat, Orach Chayim, Psalms (heavy incoming) and a book without incoming links.
- Coordinate with btn-links3 / btn-links4 (the submenu "קישורים"): read their branch first, no conflict.

## load-hidden: finding of the 7887b worker (27.12)
Linux, dev 5d32e38bf: an open TEXT tab with no action paints 52 frames in 3 s and runs about 340 tasks/s, also without semantics; a PDF tab: 0 frames. On Windows (hidden desktop, after indexing ended) the coordinator measured 0 frames at rest. Find what differs (time since opening? indexing? a ticker of one widget?) and fix it if the app causes it. Also: in every frame of text scrolling contentHasNikud (regex) is called from _buildDisplayOrderActions. Tools: wip/fix-7887b tool/perf_probe.
