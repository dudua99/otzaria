claimed: 2026-12-22T12:29:18Z by worker 99-U10
work: 7783c research (app layer of #7783) per notes/7783c.md + FIX.md
wip: wip/7783c (not yet)
instructions: notes/7783c.md, notes/7783b.md, prbody/7783b-fix, FIX.md
next: read 7783b results, set up harness
heartbeat: 2026-12-22T12:36:35Z
done so far: flutter 3.50.1 in /opt/flutter, v41 DB -> ~/.local/share/otzaria/books/seforim.db, index extracted to /opt/dl/idx/index; read app code: result snippets are engine HTML (mode-independent); mode-dependent app work = gateway primeHighlightPattern (+ highlightPatternRevision rebuilds), engineForSearch lexicons, holy-name expansion
next: host flutter test harness (real engine + real index): gateway stream timings per mode, highlight prime+compile cost, full SearchBloc run (emits, time to done)
heartbeat: 2026-12-22T12:45:52Z
done so far: harness test/perf/app_layer_7783c_test.dart (repo stream via real gateway+FRB, highlight warm-up, 100-line highlight); line source on seforim.db -> all rows ok; 1-rep: app/bridge adds ~5-15ms, no mode-specific app cost. Running 5-rep incl. aramaic/ignore-quotes/nikud/typo/fuzzy2 (/opt/dl/h3.log)
next: SearchBloc-level run (emits, time to done, facet mapping with real catalog); highlightPatternRevision rebuild cost; push wip/7783c
