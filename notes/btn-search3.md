# btn-search3 — what btn-search2 did not reach (24.12, coordinator)

Read `git show origin/prbody/btn-search2-fix:VERDICT.md` ("Left") + FILES.tsv/ACTIONS.tsv, notes/btn.md sections 0, 8, 9, 11, notes/btn-search2.md.
1. Section C first (what costs a weak computer all the time): lib/indexing and lib/search_feedback — what runs in the background, when, how much CPU and
   disk, does it make way for the user (thread priority, pauses)? Numbers on weak while scrolling a book.
2. Section A in the real app (probe): open pane, key → highlight in the text, next/previous result, clear, close, user regex, advanced (engine), PDF search.
   The double `TextBookLoaded` per key. The clean-line cache when two books are searched in turns.
3. Section B: the files of lib/search that nobody read (FILES.tsv).
In-book scan itself is done (btn-search2 qa) — do not touch section_search_utils.dart. #8046 changes the search screens: measure, do not edit its hunks.
Win rule: ≥20% AND ≥20 ms of a real action on weak, or less background CPU; no action worse. Result prbody/btn-search3-fix, branch `perf/<topic>-btn-search3`.
