claimed: 2026-12-27T06:03:23Z by worker 00-C
will do: perf load-search per notes/load27.md + notes/round24.md + notes/btn.md

update 2026-12-27T06:09:58Z
instructions: notes/load27.md (load-search) + notes/round24.md + notes/btn.md
done so far:
- library v44 downloaded (seforim-schema7.db.zst.part-000/001 of release v44-20261218123905, 8372 books, link indexes pristine)
- candidate L1 DUPLICATE: launch, owner window: main_window_screen.dart _resolveStartupIndexing computes requiresManualReindex + hasUnindexedBooks, then decision checkIndexStatus -> IndexingBloc._onCheckIndexStatus (indexing_bloc.dart:489) computes both again; the result is only IndexingComplete vs IndexingInitial
- probe test (uncommitted) test/perf/load_search_probe_test.dart on worktree perf/startup-index-check-load-search: times hasUnindexedBooks on real v44
next: probe numbers normal + weak; if >=20 ms weak -> pass the known result into CheckIndexStatus + count test; ledger LOADS.tsv rows for typing (saveLastTyping per key, search_dialog.dart:504), facets, counters
