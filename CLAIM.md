claim fix-8399 by worker 00-B at 2026-12-29T05:22:55Z
will: investigate #8399 (OC markers missing) per FIX.md + notes/new29.md section 8399
instructions: FIX.md + notes/new29.md
heartbeat 05:40Z
done so far:
- v44 (v44-20261218123905) checked: OC (book 382) HAS anchors for default commentators MA 6422/7017, Taz 3195/3317, Beer Hagola 7826/7828; Gra 0 (same as YD Gra has). Not a data gap.
- book_version: OC has 3 alt versions; app hides anchors for versionTitle != null.
next: reproduce in app code (flutter test with real db), check per-book display settings / shownCommentators / partial load
done: prbody/8399-fix 63b014cf6 (NOT READY: NEEDS REPORT + LIBRARY Gra OC 0 anchors) 2026-12-29T05:31:36Z
