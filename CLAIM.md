claim fix-7625r — worker 99-U1
2026-12-21T05:56:32Z claimed: alternative PR for #7625 per notes/7625r.md (4 review findings)
instructions: FIX.md + notes/7625r.md
next: setup env, read old branch feat/search-nav-scroll-7625
wip: wip/fix-7625r 7ebcbdc7c
done so far:
- branch feat/search-nav-scroll-7625r = upstream/dev a1ec75174 + cherry-pick of the 5 old commits (clean)
next: tests for findings 1,2,4 + release list; engine investigation for per-facet first offset
2026-12-21T06:18:27Z progress: wip 542f36e34 — findings 1,2,4 + list release done; 4 new tests fail on old code (with getter shim), 7/7+1 pass
next: finding 3 engine investigation (per-facet first offset) in /tmp clone of otzaria_search_engine v7.6.2
2026-12-21T06:18:28Z progress: wip/fix-7625r 542f36e34 — findings 1,2,4 + list release done (tests: 4 new fail on old code with getter shim, pass after). next: finding 3 engine investigation (per-facet first offset), otzaria_search_engine v7.6.2
2026-12-21T06:18:56Z running: related suites -j 1 branch then base (/tmp/w/suite.sh; list in CLAIM: test/search test/semantic_search + 6 importers)
2026-12-21T06:34:06Z heartbeat (loop)
2026-12-21T06:49:32Z done: prbody/7625r-fix e9801cf4b1 (NOT READY: maintainer decision on finding 3; branch feat/search-nav-scroll-7625r @ 542f36e34)
