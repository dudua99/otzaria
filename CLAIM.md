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
heartbeat: 2026-12-22T12:59:32Z
done so far: 5-rep dev run (h3) + 2-core run (h4): app path = engine time + 5-30ms in every mode; no mode-specific app cost. wip/7783c f6a9b61 (harness + logs h1-h3)
running: same harness on tag 0.9.98.3 (worktree /opt/wt0983, engine 7.0.1, index copy /opt/dl/idx10 with schema 10 meta) -> /opt/dl/h5-0983.log
next: compare, write prbody/7783c-fix (NOT READY with table unless a stage is proven slow)
heartbeat: 2026-12-22T13:08:54Z
done so far: 0.9.98.3 run (flutter 3.47.7, engine 7.0.1, idx10): same as dev. wip/7783c 90bf4ad has table.md. Attached DB: /opt/dl/attached-unoff.db (hardlink of seforim.db) + 3,400 books db:unoff:<id> LibraryDb indexed into /opt/dl/idxatt (test/perf/attach_index_7783c_test.dart, 113 s)
running: /opt/dl/runatt.sh -> h6 (facet /) and h7 (facet /מאגר לא רשמי), 3 reps
next: table, prbody/7783c-fix NOT READY
