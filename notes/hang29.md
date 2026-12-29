# Hang reports, 29.12 (owner: until the end of 31.12 we also take the hang issues assigned to palmoni5)

The threads are in notes/in/<N>.md: read the whole thread of every issue in your section first. The automatic
triage text is a guess, not a fact. Do not change assignees, write no comments, open no PR: the coordinator does that.
New hangs that arrive until 31.12 are added here by the coordinator. After 31.12: only what was already started.

Rules for every section
1. Work on the latest upstream/dev. The reports are from 0.9.98.3 / dev builds; first check whether dev already fixed it
   (say which commit, and prove it with a measurement on both sides, not only from the code).
2. REPRODUCE by counting work, not by seconds: widgets mounted in one frame, listeners, nodes visited, rows read on the
   UI isolate. Then time it on a slow machine (CPU throttled). A failing test before the fix, green after.
3. No reproduction = no speculative fix. Then the result is: what was tried, what is excluded, and what exact line in the
   hang record would identify it next time (only if it is cheap, off the UI thread and has no private text).
4. Several issues with one proven cause = one branch, one PR ("Fixes" only for what is proven, otherwise "Refs").
   Two causes = two branches.
5. Look at the open PRs before touching a file. No new settings. No blanket ExcludeSemantics: visible text stays accessible.
6. Every temporary Windows job has a time limit. Save progress to wip/fix-<key> after each step.
VERDICT.md: line 1 READY / NOT READY, then a table: issue | proven cause | fixed in dev? | fix | what is still open.

## hang-build: #8441 #8435 #8286 #8287 #8288 #8302 (book "Tur" / Shulchan Aruch, 4 GB machines)
One frame mounts (or unmounts, #8302) a huge tree. 2605770176, 5289d278d6 and a0c2de594 are in dev and not in the
reporters' version. Count the items mounted in the first frame and after a far jump, in v44, for: the regular view, page
shape, continuous reading, split with 4 commentators, restore of 3 tabs at startup, partially loaded book. Compare
0.9.98.3 with dev. If one of them still mounts hundreds of rows in one frame, fix that one. State per issue whether dev covers it.

## hang-sem: #8418 #8375 #5498 #8285 (semantics on)
Cost of one frame with semantics enabled: search screen with many results + the report dialog open + 8-10 tabs, and the
reader. Count render objects visited by flushSemantics and which hidden subtrees (background tabs, closed panes, rows out of
view) are still walked. #5632 did this for the closed side pane. Also find what rebuilds the whole tree in #8418.

## hang-ticker: #5994 (42 s, no memory pressure)
Hypothesis of the thread: listeners of the TickerMode notifier accumulate in a tab. Measure the number of listeners while
scrolling a lot, opening/closing panes and tabs, in the tools ("Acronyms"), reader, search. A number that only grows = leak: find the
owner. Then N / 2N / 4N closing time. If nothing grows, say so with the numbers.

## hang-db: #8402 #8389 (+ side point of #7517)
Synchronous SQLite on the UI isolate. #8402: selectCommentatorsByBook for a book that is not official. #8389: a
personal book (source u) opened + switching to settings; getBookContentRange skips the isolate for user books. #7517 side point:
PendingReportStore.listByKind runs a synchronous select. List EVERY synchronous query that still runs on the UI isolate in
these paths with rows and time, then move the expensive ones to the existing worker. Two problems = two branches.
Related and waiting for a maintainer: #8168 (read worker queue). Do not redesign the worker here.

## hang-ext: #8280 (9 s, 21 s after start)
The sync of external links runs in Isolate.run and allocates a lot while the UI isolate waits for a GC. Measure allocations and
the longest UI pause with and without the sync, on a slow core. Cheaper parsing first (refKeyTokens / _expandDafMarks), identical output.

## hang-note: #5131 (141-164 s)
A whole book pasted into a personal note. Two separate parts: (1) drafts are encoded and written on the UI isolate into the
settings box: measure for 10K / 100K / 1M characters, fix without losing any draft, old drafts are still read; (2) layout of one huge
paragraph in the editor: only measure and describe options, a size limit is a decision of the owner / maintainers.

## hang-webview: #8462 #8340 (repo flutter_inappwebview, branch from the pin of upstream/dev)
#8462: UI thread in CopyResource waits for the D3D critical section that the raster thread holds. Same family as #7389 / #7776:
read what was fixed there and whether the reporter's build has it. Find every place where the capture code and the raster
thread use the same immediate context, and whether a lock order or a long hold is possible. Prove with a stress test on
windows-2025 with WARP (the report has d3d10warp). #8340: message handling in the plugin, decode if possible, one sample only.
Do not mix with crash8447 (fix/engine-teardown-messenger-8447).
