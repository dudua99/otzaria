claim fix-btn-click300b 2026-12-24T12:47:17Z worker 99-U9
instructions: FIX.md + notes/round24.md + notes/btn.md + note for btn-click300b
wip: wip/fix-btn-click300b (not yet)
next: read notes, setup flutter
2026-12-24T12:51:02Z progress:
base: perf/first-click-now-btn-click300 @ 81ea22d74 (its QA head so far), own branch perf/first-click-now-search-btn-click300b
done so far: read code. Plan: tantivy main card + sibling rows and semantic card -> FirstTapNow with waitIf (pane closed / same result shown / modifier) ;
 double tap bumps _previewRequestId (drops in-flight preview + late focus); semantic: preview feedback event delayed until the double-tap window closes, cancelled on double.
 external list: NOT safe (toggle sets _openingId so _openResult during it returns early; non-downloaded books open directly on first click → second click lands on reader) → stays waiting.
next: tests in test/search/search_result_preview_toggle_test.dart + semantic test, then code
