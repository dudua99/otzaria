claim: fix-sem5994
started: 2026-12-30T10:10:36Z
worker: 99-U9
instructions: FIX.md + notes/pal30.md rules + section sem5994
plan: measure semantics flush cost per screen on dev
wip: wip/fix-sem5994 (measurement harness; local Flutter SDK patch counts _RenderObjectSemantics.updateChildren calls, not committed)
done so far:
- harness test/semperf/sem_measure_test.dart on MainWindowScreen fixture (home/reader/search/settings): hover/tooltip changes revisit 20-60 render objects, tree 37-87 nodes, no whole-tree walk
next: first full semantics build cost (semantics enabled late) for N/2N/4N tabs/lines; non-lazy data lists (agent search)
heartbeat: 2026-12-30T10:20:34Z
