claim: 2026-12-31T13:59Z worker 00-G
will: speed31c perf per notes/dec31.md speed31+speed31c, notes/round29.md perf29
wip: wip/fix-speed31c 53028aac8
instructions: notes/dec31.md speed31/speed31c + notes/round29.md perf29 + notes/round24.md + notes/btn.md 7-12
done so far:
- scout: search results list (tantivy_search_results.dart), settings screen (settings_screen.dart + tabs), personal notes screen
- candidate A: _loadBookDisplay setState for every distinct book even when display == general (not tanach, empty layer) -> rebuild of every visible card. Count test test/search/search_result_book_display_rebuild_test.dart fails on dev (8 extra card builds, expect 0)
next: fix in lib/search/view/tantivy_search_results.dart _loadBookDisplay (skip setState when display renders like general), then related tests branch vs dev
heartbeat: 2026-12-31T14:08:57Z
