# btn-readerA2 — the rest of area readerA (24.12, coordinator)

btn-readerA measured 7 of 210 handler rows and read 2 of 47 files: `git show origin/prbody/btn-readerA-fix:FILES.tsv` / ACTIONS.tsv, scenario readera_test.dart. Continue from the first
"no" row (lib/book_common/range_edit/text_range_edit.dart). Its fix (exitSelectionMode) is done: build and measure WITH perf/reader-click-btn-readerA merged, otherwise every
click shows the old rebuild. Rules: notes/btn.md 0, 8, 9, 11. Read for the known patterns first (section 8), measure only what looks costly; actions a user does often come first:
copy, highlight, note on a line, dictionary, commentator menu, next/previous section, font size, page up/down.
Win rule: ≥20% AND ≥20 ms on weak, or a proven needless rebuild/DB read removed by a very small change. Result prbody/btn-readerA2-fix, branch `perf/<topic>-btn-readerA2`.
