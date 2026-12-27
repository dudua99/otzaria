claimed: 2026-12-27T06:03:23Z by worker 00-C
will do: perf load-search per notes/load27.md + notes/round24.md + notes/btn.md

update 2026-12-27T06:09:58Z
instructions: notes/load27.md (load-search) + notes/round24.md + notes/btn.md
done so far:
- library v44 downloaded (seforim-schema7.db.zst.part-000/001 of release v44-20261218123905, 8372 books, link indexes pristine)
- candidate L1 DUPLICATE: launch, owner window: main_window_screen.dart _resolveStartupIndexing computes requiresManualReindex + hasUnindexedBooks, then decision checkIndexStatus -> IndexingBloc._onCheckIndexStatus (indexing_bloc.dart:489) computes both again; the result is only IndexingComplete vs IndexingInitial
- probe test (uncommitted) test/perf/load_search_probe_test.dart on worktree perf/startup-index-check-load-search: times hasUnindexedBooks on real v44
next: probe numbers normal + weak; if >=20 ms weak -> pass the known result into CheckIndexStatus + count test; ledger LOADS.tsv rows for typing (saveLastTyping per key, search_dialog.dart:504), facets, counters

update 2026-12-27T06:18:19Z
wip: wip/fix-load-search f02430c68 (branch perf/startup-index-check-load-search: test 73c5be9ca + fix)
- WIN candidate L2: HiddenLibrarySelection.isBookHidden built PerBookSettings.bookKey for every book with empty bookKeys; booksForIndexing on v44 5.7 ms -> 0.57 ms (JIT, normal). Count test hidden_book_key_skip_test: title reads 2000 dev -> 0
- L1 duplicate check measured (see above), kept as ledger row
- probe saved here: load_search_probe_test.dart (put it in test/perf/ of the worktree, OTZARIA_REAL_DB=<v44 seforim.db>)
next: interleaved before/after x5 normal + weak (taskset -c 0 + cpulimit -l 40) after the 8142b shards end; LOADS.tsv; related tests base vs branch; prbody

update 2026-12-27T06:24:01Z
measured: probe4 normal, probe5 cpulimit40, probe6+7 slow core (share core 0 with 2 busy loops); logs + LOADS.tsv draft here
next: related tests base vs branch, prbody/load-search-fix

done: prbody/load-search-fix dce1c5e9f (2026-12-27T06:32:23Z)
