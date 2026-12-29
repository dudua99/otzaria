claim: fix-re7669
time: 2026-12-29T05:06:01Z
worker: 00-W2
instructions: FIX.md + notes/new29.md (re7669)
wip: wip/fix-re7669 (not yet)
next: start
update 2026-12-29T05:07:43Z: old head pr-7669 d457e8b6a (5 commits over dev e34af2750). Layout-time text change = _fitTurSeifGaps in selection_fill_text.dart (sets RenderParagraph.text in performLayout) -> regression 1. withTurSeifSpaces regex on shown text -> regression 2.
next: flutter 3.50.1 setup; failing tests for both regressions on d457e8b6a; then design without layout-time text change (wider breakable space before the tag that hangs at line end).
