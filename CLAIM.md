claim: fix-re7669
time: 2026-12-29T05:06:01Z
worker: 00-W2
instructions: FIX.md + notes/new29.md (re7669)
wip: wip/fix-re7669 (not yet)
next: start
update 2026-12-29T05:07:43Z: old head pr-7669 d457e8b6a (5 commits over dev e34af2750). Layout-time text change = _fitTurSeifGaps in selection_fill_text.dart (sets RenderParagraph.text in performLayout) -> regression 1. withTurSeifSpaces regex on shown text -> regression 2.
next: flutter 3.50.1 setup; failing tests for both regressions on d457e8b6a; then design without layout-time text change (wider breakable space before the tag that hangs at line end).
update 2026-12-29T05:15:33Z: flutter 3.50.1 at /home/user/flutter (needs apt libgtk-3-dev for native hooks). Prototype test test/zz_proto/gap_proto_test.dart: in justified lines SkParagraph gives EVERY breakable space the same width (wordSpacing / fontSize on the space before the tag are equalized: 19.62 vs 19.62); NBSP keeps its width but does not hang. => no static span styling gives "wide mid-line, zero at line edge". Remaining no-text-change design = placeholder (WidgetSpan replacing the gap char, width set in layout).
next: failing tests for regression 1 (selection after width change) and 2 (original nbsp after סעיף, no source) on d457e8b6a; comparison of designs in VERDICT.
update 2026-12-29T05:22:07Z: wip/fix-re7669 @ 1b6a2d177 = d457e8b6a + 2 failing tests (fail on old head, pass on dev) + engine probes. Measured: placeholder allows a line break after it; glue (nbsp before tag) loses "gap larger" in 106/764 widths.
next: write prbody/re7669-fix NOT READY with design comparison (maintainer decision).
done: prbody/re7669-fix cc60c4465 (NOT READY, maintainer decision; wip/fix-re7669 @ 1b6a2d177) 2026-12-29T05:22:59Z
