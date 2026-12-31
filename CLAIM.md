claim: fix-speed33
time: 2026-12-31T18:21:40Z
worker: 00-E
what: speed33 perf (notes, bookmarks, history screens)
instructions: notes/dec31.md sections speed31 + speed33, notes/round29.md perf29 rules, FIX.md
wip: wip/fix-speed33 (not yet)
heartbeat: 2026-12-31T18:23:01Z
done so far: read history_screen, bookmark_screen, ItemsListView (sort/search-key caches exist). speed32b (perf/personal-3112 @ 1b1d44af2) moved history mutate to worker isolate; bookmarks mutate not done.
candidates: (1) bookmark delete/save with 2000 rows: whole-list decode/encode on UI isolate (bookmark_bloc _applyBookmarks -> repository.mutateBookmarks) -> same pattern as speed32b; (2) bookmark_screen items: [...groups, ...state.bookmarks] new list each panel build -> ItemsListView sort + search-key caches miss; _byCategory comparator builds bookIdentity (p.normalize) per compare.
next: measure (1),(2) with speed32b harness test/zz_local/personal_scale_test.dart from wip/fix-speed32b 8d39396b1
heartbeat: 2026-12-31T18:26:09Z
wip: wip/fix-speed33 12c6b7825 (branch perf/personal-3112b on top of perf/personal-3112 @ 1b1d44af2 of speed32b)
done so far: harness (not committed) bookmark delete 2000 rows JIT 3x6: total 71-146ms, maxUiGap 29-62ms on 1b1d44af2. count test 37cd79584 fails there (3000 != 0), fix 12c6b7825 passes. sort of 2000 bookmarks ~7-11ms (not worth it).
next: related tests (importers of bookmark_bloc/bookmark_repository) branch vs 1b1d44af2; fix test fakes that implement BookmarkRepository and now miss removeBookmarkByIdentity; re-measure after.
heartbeat: 2026-12-31T18:34:12Z
wip: wip/fix-speed33 f7dadea97 (37cd79584 count test, 12c6b7825 fix, f7dadea97 test fakes: mixin test/helpers/inline_bookmark_removal.dart; final branch = squash fix+fakes)
running: /tmp/runrel.sh = flutter test -j 2 on 53 files importing bookmark_bloc/bookmark_repository, branch then ../b32 (1b1d44af2)
next: harness re-measure (bm_scale_test from claim notes: 2000 bookmarks, removeBookmarkAndSave x6, Timer 1ms gap) on both; final branch perf/personal-3112b; prbody/speed33-fix
done: prbody/speed33-fix 71f5e5328 (branch perf/personal-3112b @ db3b28dd1) 2026-12-31T18:49:49Z 00-E
