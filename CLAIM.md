claim: speed49
started: 2027-01-01T02:09:07Z
worker: 00-C
instructions: WORKER.md + FIX.md + notes/jan01.md speed49 (rules speed43-45)
plan: search results speed: scrolling, opening a result, back to the list; count work built/read more than once; older TABLE.tsv first
wip: wip/fix-speed49 (not yet)
done so far: -
next: setup flutter + read older speed TABLE.tsv
heartbeat: 2027-01-01T02:18:38Z
done so far: flutter 3.50.1 + libgtk-3-dev; worktree /home/user/s49 (perf/results-0101 on upstream/dev 23f98fdfd); probe test/search/probe49_test.dart: scroll = only new cards build; hide/show tab ~20 elements; width change (preview pane open/close animation, AnimatedContainer in AdaptiveSidePane) rebuilds ALL visible cards every frame: 12 frames = 4,074 element builds, 47 card builds
finding: LayoutBuilder in TantivySearchResultsState._buildListenerArea (tantivy_search_results.dart:1163) only feeds _anchor.onWidth; constrains param of _buildResultsContent unused
next: replace LayoutBuilder by a layout-time width observer (RenderProxyBox), counting test first; twin in semantic_search_results_screen
