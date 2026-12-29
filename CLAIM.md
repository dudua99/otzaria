claim fix-hang-sem
started: 2026-12-29T16:11:55Z
worker: 99-U8
instructions: FIX.md + notes/hang29.md section hang-sem
next: read notes
heartbeat: 2026-12-29T16:22:29Z
wip: wip/fix-hang-sem fafd77458
done so far:
- static: background reading tabs (PageView+KeepAlive) and main screens are excluded from semantics walk (RenderSliverMultiBoxAdaptor.visitChildrenForSemantics skips _keepAliveBucket); search results/nav tree/scope menu are lazy slivers; closed ContextOverlayPanel = AnimatedOpacity 0 (excluded)
- measured (test/tabs/zz_sem_measure_test.dart on wip): reader tabs=1: 2079 render objects, walk 1993, 103 nodes; tabs=10: 12923 render objects, walk 1987, 0 in background tabs
next: search side panel with many results + report dialog (preview expanded with large diagnostics/errors), then write NOT READY result per hang29 rule 3 unless a hidden walked subtree is found
