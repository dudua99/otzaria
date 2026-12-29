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
heartbeat: 2026-12-29T16:28:51Z
wip: wip/fix-hang-sem fead8d830
FINDING (measured, test/tabs/zz_sem_measure_test.dart 'dialog'): opening a plain dialog over ReadingScreen with 10 tabs rebuilds 7212 elements, 6003 of them inside BACKGROUND books; closing: 7169 / 6003. Dirty roots: TextBookViewerBloc + BlocBuilder<TextBookBloc> of every tab, dependency [_ModalScopeStatus] = isContentCovered(context) -> ModalRoute.of(context) called from reader callbacks (text_book_screen.dart:662,1122; also pdf/commentators/talmud).
next: fix isContentCovered to read route status through ReadingScreen (already depends since 4f726ddcc) without registering a dependency; failing test = background rebuilds on dialog open must be 0; check open PRs touching content_covered.dart/reading_screen.dart
heartbeat: 2026-12-29T16:34:00Z
FIX: branch wip/fix-hang-sem-fix (= fix/dialog-rebuilds-background-tabs-8418 local) fb1dffc4b test (fails on dev: 3984 background rebuilds), 7cbdd580e fix (RouteStatusAnchor in content_covered.dart; ReadingScreen._cachedTabView wraps each tab). 10 tabs: open dialog rebuild 7212 -> 572, background 6003 -> 27 (framework TapRegion only).
running: flutter test -j 2 test/tabs test/navigation test/text_book test/pdf_book test/widgets on branch (/tmp/suite_branch.log), then same on dev
next: dev suite, analyze/format/ui_lint, merge-tree vs open PRs (#7417 touches reading_screen.dart), write prbody/hang-sem-fix (Refs #8418 #8375 #5498 #8285 — not proven to be the whole 13s)
heartbeat: 2026-12-29T17:10:15Z
branch pushed: fix/dialog-rebuilds-background-tabs-8418 @ 7cbdd580e
branch suite: 9873 passed, 1 skipped, 1 failed (navigation_repository_test 'מסד שאינו קריא' = chmod as root)
running: same suite on dev (/tmp/suite_dev.log)
next: push prbody/hang-sem-fix (draft body ready)
done: prbody/hang-sem-fix 3ea89bdbb (2026-12-29T17:47:20Z) READY (Refs), branch fix/dialog-rebuilds-background-tabs-8418 @ 7cbdd580e
