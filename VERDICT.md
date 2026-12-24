READY
4278r, by 99-U1. Branch fix/reader-scroll-pixel-snap-4278r @ a48b5790a on upstream/dev 1df534c09: 2 commits, the test first and then the fix. PR title: "קורא: בגלילה איטית כל השורות זזות יחד, בלי שהרווח ביניהן נושם (issue #4278)". Refs #4278.
Fix: PixelSnappedScrollOffset (new file, 103 lines) around the reader's list, in one place (`_withReadingExtentEstimation`). It paints, hit-tests and transforms the list shifted by pixels - round(pixels*dpr)/dpr, i.e. the painted scroll offset lands on a whole physical px, while the position keeps its exact value. It listens to the viewport's offset and repaints only. No package fork.
Fail-on-dev: the new test fails on dev (all lines move 0.125 phys px at dpr 1.25) and passes with the fix.
Real app (Linux debug, Xvfb, library v43, the pixel harness of qa-4278j adapted to the reader; evidence in wip/fix-4278r qa4278r/):
- dpr 1.25 and 1.75 (בראשית, משנה ברורה): on dev, part of the lines jump at interleaved moments, which is the reported breathing. With the fix, the whole picture moves once per physical px.
- dpr 1.0 and 1.5: dev already moves everything together; dev and the fix are identical.
- A move of exactly 1 row never gives a clean 1-row match in this engine. That is the same on dev at dpr 1.0, so it is not caused by this fix.
- The same position + 1e-7 px gives the same picture in 20 of 20 pairs, so no flicker was seen.
Which input it matters for: anything that passes through fractional offsets at 125%/175%. That means touchpad, drag, fling, and the slow tail of every smooth wheel notch (SmoothWheelScroll decays through sub-pixel steps). A plain whole-pixel jump does not show it.
Fling (widget level, 150 frames): the per-frame moves are identical to dev.
- In the flutter_tester font, lines whose physical top is exactly x.5 can round differently in a frame (floating noise). In the real font, line heights are fractional and the micro control above was clean.
- If Windows shows a 1 px flicker of single lines during a scroll, that is the place to look.
Tests: test/text_book + test/widgets, branch 6590 pass / 0 fail / 1 skip; dev 6589 pass / 0 fail / 1 skip (+1 = the new test). flutter analyze, dart format and ui_lint --check are clean. merge-tree is clean with #8046 #8144 #8160 #8199.
Not checked: Windows (fractional scaling there is the main real case), macOS, Android; a real-app fling frame-time profile; RTL selection-handle drag during a scroll (by code: same transform).
No screenshots: the change only shows in motion; at rest the picture is identical, because the shift is 0 at a whole offset.
Local visual check advised: Windows at 125%, open בראשית, scroll slowly with a touchpad and look at the space between lines, dev against the branch.
