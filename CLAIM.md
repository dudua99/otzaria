claim: 2026-12-24T09:38:57Z
worker: 99-U1
item: btn-nav perf (notes/btn-areas.md section btn-nav; rules notes/round24.md + notes/btn.md)
instructions: notes/round24.md + notes/btn.md + notes/btn-areas.md + prbody/btn-harness-fix
next: setup env, read rules
update 2026-12-24T09:40:54Z:
done so far: worktree /root/w/nav (perf/nav-btn-nav from upstream/dev b872addec) + probe files uncommitted; flutter 3.50.1 /root/flutter; setup_linux_probe_env running (needed apt-get update first); fetch_real_library failed (zstd missing) -> rerun after setup
candidate A: in-book search (simple mode, default) contentLoader = splitContentLines(repository.getBookContent(book)) at text_book_screen.dart:3093 re-reads the whole book while TextBookLoaded.content is often fully loaded (warming). measure + equality next
next: Dart harness on real v44: getBookContent+split time for big books; check state.content == split(getBookContent) on 200+ books
update 2026-12-24T09:47:51Z: env ready (setup, v44 library in ~/.cache/otzaria-real-library, native deps, pub get). local harness test/zz_local/nav_search_content_bench_test.dart needs libzstandard_linux_plugin.so from the linux build. scenario integration_test/action_probe/nav_test.dart (local).
running: tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/nav_test.dart --cpu normal --runs 1 --out /root/ap/base1.tsv --count-builds (first build 15-25 min)
update 2026-12-24T09:52:33Z: fix A written (patch saved in wip soon): text_book_screen.dart _buildSearchView contentLoader uses bloc.state.content when all lines loaded (identical book), else getBookContent as before; count test test/text_book/view/text_book_search_reader_content_test.dart (getBookContent reads 0 vs 1). baseline probe build running (base1).
update 2026-12-24T10:11:46Z: wip/fix-btn-nav @ 270637051 (test 76b75d9e7 fails on dev 1 vs 0, fix passes). equality 257 v44 books (20 largest + 240 random): reader warmed lines == split(getBookContent), 0 diffs. probe: in-book search scenario repaired (setup calls the search BarButton onPressed; runner stamp now includes the untracked scenario hash). running base4 (dev) normal; then fix build, then 5 runs each side + harness timing.
update 2026-12-24T10:28:57Z: before-normal (dev, 5 launches) done: big book (מיקרופדיה תלמודית) search content 3522 cold / 2456 warm ms median; small 722/644. running after-normal (fix) 5 launches. next: weak runs, harness timing (getBookContent+split), ledgers, prbody.
update 2026-12-24T10:41:28Z: after-normal done (big content 3522->2358 cold, 2456->1329 warm; rss -44MB). tool repair pushed perf/action-probe-btn c08c19a16. running after-weak (fix binary, --no-build, big only, 5 runs); then revert lib, before-weak (dev build).
update: (correction) base suite run was interrupted; redo pending. running after-weak 5 runs.
update 2026-12-24T10:56:17Z: merge-tree: no new conflicts vs #8120 #7528; #6220 same conflict set as dev. prbody draft in /root/ap/prbody (BODY/FILES/ACTIONS). after-weak 3/5 runs done; base suite rerun in clean worktree /root/w/navb.
update 2026-12-24T11:07:42Z: base suite 2749/0, branch 2751/0. harness timing done. after-weak run 4/5. next: revert lib in /root/w/nav, before-weak 5 runs (dev build), then finalize prbody + branch perf/in-book-search-reader-lines-btn-nav.
update 2026-12-24T11:17:41Z: result branch perf/in-book-search-reader-lines-btn-nav @ 3256d0e8e (test 2b7509f84) on upstream/dev 8baff6110 pushed. running before-weak (dev). next: finalize prbody/btn-nav-fix.
update 2026-12-24T11:23:54Z: before-weak run 1/5 (dev). prbody draft ready in container; waiting.
update 2026-12-24T11:31:34Z: before-weak run 3/5.
done: prbody/btn-nav-fix 0509ffd403 — READY, branch perf/in-book-search-reader-lines-btn-nav @ 3256d0e8e (2026-12-24T11:43:20Z)
