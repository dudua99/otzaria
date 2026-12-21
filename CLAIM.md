claim: fix-7977 by worker 99-U8 at 2026-12-21T18:00:01Z
heartbeat: 2026-12-21T18:13:52Z
instructions: FIX.md + notes/7977.md + notes/in/7977.md
wip: wip/fix-7977 e084cbcd8
done so far:
- v41 DB: book 3920 תורת הבית הארוך 219 lines; standalone "עירוי" 8x (lines 115,130,148,173); prefixed forms only in 150,171,172 (ועירוי)
- test 2b69e5350 fails on dev (text_book_search_engine_route_test 'יש אפשרויות מילה'); fix e084cbcd8 passes (fallback uses computeHighlightSpans when word options on)
next: related suites -j 1 branch vs base (test/text_book test/search), analyze/format/ui_lint, merge-tree vs open PRs, prbody
done: prbody/7977-fix 857608a26199c097f17714189ce2e852261aa20d (branch fix/in-book-search-word-options-7977 @ e084cbcd8) 2026-12-21T18:28:33Z
