claim: fix-btn-search2
time: 2026-12-24T11:34:35Z
worker: 99-U9
instructions: WORKER.md + notes/round24.md + notes/btn.md + notes/btn-search2.md
wip: wip/fix-btn-search2 (none yet)
next: read notes, set up env, measure section A (search inside a book)
heartbeat: 2026-12-24T11:35:50Z
done so far:
- env: flutter 3.50.1 in /root/w/flutter, worktree /root/w/base (upstream/dev 8baff6110) branch perf/search-in-book-btn-search2, probe files checked out uncommitted; setup_linux_probe_env.sh + fetch_real_library.sh --with-index running
- read: search_pane_base.dart (debounce 250 since d5c2ca186 / earlier, deliberate), text_book_search_screen.dart 1-720, bloc content loading (warm budget 48M chars: full book ends up in state.content while tab visible)
next: Dart harness on real v44 DB: getBookContent+split vs scan time for small/big books; check if state.content is complete+identical
heartbeat: 2026-12-24T11:43:20Z
done so far:
- library v44 + index in ~/.cache/otzaria-real-library (fetch_real_library.sh --with-index)
- local harness test/zz_local/search2_bench_test.dart (db read / split / SendPort copy / first+next scan per book) — needs LD_LIBRARY_PATH=build/linux/x64/profile/bundle/lib (zstd plugin)
- local scenario integration_test/action_probe/search2_test.dart (big first search, big next query, after tab return, small first search)
- running: run_action_probe.sh --scenario integration_test/action_probe/search2_test.dart --cpu normal --runs 1 --warm 1 --count-builds (build + smoke)
next: run harness, decide candidates (reuse reader lines; debounce), then probe 5 runs before
