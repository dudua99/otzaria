claim: fix-speed98
worker: 00-B
time: 2027-01-02T00:23:30Z
instructions: FIX.md + notes/jan01.md section "speed98 speed99 speed100" + notes/round29.md perf29 rules + speed81 rules
wip: wip/fix-speed98 99e73e390
done so far:
- flutter 3.50.4 + libgtk-3-dev needed for flutter test (native assets)
- test/tzurat_hadaf/zz_measure98_test.dart (harness of talmud_daf_turn_rebuild_test): TalmudDafBookView alone: app switch x5 = 0 rebuilds, minimize+restore = 0, idle = 0
next: measure daf keyboard shortcuts and ReaderCommentaryPane open/close with a tab; then page-shape (PageShapeScreen) lifecycle/panels
heartbeat: 2027-01-02T00:31:17Z
