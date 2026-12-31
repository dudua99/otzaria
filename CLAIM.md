claim: 2026-12-31T13:59Z worker 00-G
will: speed31c perf per notes/dec31.md speed31+speed31c, notes/round29.md perf29
wip: wip/fix-speed31c c4860d5a1
instructions: notes/dec31.md speed31/speed31c + notes/round29.md perf29 + notes/round24.md + notes/btn.md 7-12
done so far:
- scout: search results list (tantivy_search_results.dart), settings screen (settings_screen.dart + tabs), personal notes screen
- candidate A: _loadBookDisplay setState for every distinct book even when display == general (not tanach, empty layer) -> rebuild of every visible card. Count test test/search/search_result_book_display_rebuild_test.dart fails on dev (8 extra card builds, expect 0)
next: fix done c4860d5a1 (count test 19,533 -> 23 element rebuilds after first screen, 20 results/20 books, local harness). Running test/search -j1 branch vs dev (logs /tmp, rerun: flutter test -j 1 test/search). Then scout settings + notes for a second win
heartbeat: 2026-12-31T14:14:12Z
done: prbody/speed31c-fix 0ab02a8b9 (branch perf/results-3112 @ 5fca4fb00) 2026-12-31T14:31:27Z
