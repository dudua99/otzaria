claim: fix-btn-comm3
time: 2026-12-24T14:29:37Z
worker: 99-U7
instructions: WORKER.md + notes/round24.md + notes/btn.md (0,8,9,11) + notes/btn-comm3.md + prbody/btn-comm2-fix VERDICT
wip: wip/fix-btn-comm3 (none yet)
next: read btn-comm2 VERDICT rows F,C,D; code-trace item 1 (commentators tab line click in same chapter)
wip: wip/fix-btn-comm3 1ad8ebfb4 (btn-comm3/FINDINGS.md, comm3_bench_test.dart, comm3_bench.log)
done so far:
- F traced + measured (real v44, read-only, 6 release indexes): a line click inside the SAME chapter with the commentators tab shown re-reads the whole chapter window (start-150..end+200, ALL targets): בראשית ch.1 35,665 links 576 ms warm / 631 cold; ברכות 5,407 links 93 ms; משנה ברורה 11 ms; בית יוסף 9 ms (normal). Chain: commentators_tab_screen.dart:762 listener -> :651/:659 -> LoadAllLinksForIndices -> text_book_bloc.dart:3989 -> _loadLinksInBackground(force, forceLoadAll) :3541.
- BLOCKER for a tab-only skip (the note's rule): TextBookLoaded has no field saying which targets/window the current links are; reader window loads with shown targets can REPLACE the all-target links (replaceExisting ~3647). A skip by "same chapter" alone can drop commentators = quality loss. Options (a) tab tracks identical(state.links) after its own load - cannot attribute which load produced the list; (b) exact-cover check in the bloc outside held hunks (needs coordinator OK: note says no bloc edits). Details in FINDINGS.md.
- C, D not started; real-app probe not set up in this container.
interrupted: 2026-12-24T14:32:03Z run time limit (3 h) near; F needs a coordinator decision (bloc edit allowed for an exact-cover skip, or expose the applied links signature in the state)
next: coordinator decision on F (a)/(b); then count test (2 clicks same chapter = 1 getBookLinksInRange) + probe scenario (commentators tab as pane of a combined tab); C and D as in notes/btn-comm3.md

takeover: 2026-12-24T15:07:09Z from 337a7a50dc834692ca5aa38fc1c0284f36f4f445 by otzaria worker 99-U1 (coordinator decision on F (b) given 24.12 16:45 IL in notes/btn-comm3.md)
next: implement F (b) skip in _onLoadAllLinksForIndices + count test; then C, D

heartbeat: 2026-12-24T15:15:06Z (99-U1)
done so far (99-U1):
- F (b) implemented on perf/commentators-tab-same-chapter-btn-comm3 @ d40dee438 (base upstream/dev 321f6da86): commit 2e97b0d6d test, d40dee438 fix (_holdsAllTargetLinksFor helper next to _isLinksWindowSufficient + early return in _onLoadAllLinksForIndices).
- test/text_book/bloc/commentators_tab_same_chapter_links_test.dart: 7 tests pass; on dev 2 fail (5 clicks same chapter = 5 reads on dev, 1 with fix).
- Finding: commentaries-below mode (showSplitView false) -> each click starts the reader's own shown-target load (_onSelectionEvent _isCommentariesBelowMode branch) which REPLACES the all-target links -> the tab must reload (skip never happens there; unchanged). Default splitedView=true -> skip applies.
next: equality on real v44 (200 clicked lines, 3 books), merge-tree vs open PRs, related suites, analyze; then C, D.
