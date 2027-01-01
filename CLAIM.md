claim: speed50
started: 2027-01-01T02:13:42Z
worker: 00-B
instructions: WORKER.md + FIX.md + notes/jan01.md speed49/50/51 (rules speed43-45)
plan: notes, bookmarks, history with 1,000 entries each: count what is built/read/saved more than once; older TABLE.tsv first
wip: wip/fix-speed50 (not yet)
done so far: -
next: setup flutter + read older speed TABLE.tsv
heartbeat: 2027-01-01T02:21:16Z
done so far: flutter 3.50.1 ~/flutter (needs apt libgtk-3-dev for super_native_extensions); worktree /home/user/w50 branch perf/lists-0101 on upstream/dev 794e94faf; older: speed32b (history save in worker, merged), speed33 (bookmark delete in worker, merged), speed39 (notes add/delete, separate PR)
finding: bookmark ADD, relabel, scoped clear, and history RemoveHistory / scoped clear still go through mutate = whole list decoded+encoded on UI isolate. dev N=1000: bm add UI gap 16-49ms, hist remove 15-25ms (test/zz_local/lists_scale_test.dart, to be pushed to wip)
next: counting test + move bookmark add (and history remove) to mutateInWorker
heartbeat: 2027-01-01T02:41:01Z
wip: wip/fix-speed50 c5b09dce4 (has a fixup commit); clean local branch perf/lists-0101 = 33e3076ed 3c71c8997 3f7cad40c c42ed7603 (same tree)
done so far: pair 1 bookmark add in worker (test fails on dev 3001 != 0, passes), pair 2 RemoveHistory in worker (3000 != 0, passes); fakes: InlineBookmarkRemoval renamed InlineBookmarkWrites (+add)
running: related tests (/tmp/union.txt = files importing bookmark_bloc/bookmark_repository/history_bloc/history_repository/helpers) branch /home/user/w50 and dev /home/user/base50, flutter test -j 2
next: compare counts, measure N=1000 dev vs branch (measure/lists_scale_test.dart.txt), analyze/format/ui_lint, merge-tree, prbody
heartbeat: 2027-01-01T02:56:14Z (loop)
done: prbody/speed50-fix 0289d1ce277332ca2403945911e9c1974399c444 (branch perf/lists-0101 c42ed7603, READY) 2027-01-01T03:00:55Z
