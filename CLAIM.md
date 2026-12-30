claim: fix-sem5994
started: 2026-12-30T10:10:36Z
worker: 99-U9
instructions: FIX.md + notes/pal30.md rules + section sem5994
plan: measure semantics flush cost per screen on dev
wip: wip/fix-sem5994 (measurement harness; local Flutter SDK patch counts _RenderObjectSemantics.updateChildren calls, not committed)
done so far:
- harness test/semperf/sem_measure_test.dart on MainWindowScreen fixture (home/reader/search/settings): hover/tooltip changes revisit 20-60 render objects, tree 37-87 nodes, no whole-tree walk
next: first full semantics build cost (semantics enabled late) for N/2N/4N tabs/lines; non-lazy data lists (agent search)
heartbeat: 2026-12-30T10:20:34Z
progress 2026-12-30T10:26:35Z:
- FOUND: lib/text_book/view/alt_toc_sidebar_view.dart builds the whole tree in ONE ListView item; selection change / scroll of the pane re-walks semantics of every tile: 250 tiles 5,362 updateChildren calls, 500 10,612, 1000 21,112 (linear). hover constant 298. harness test/semperf/sem_alttoc_test.dart on wip.
next: try Semantics(container:true) per tile vs lazy flatten; failing count test; fix branch fix/alt-toc-semantics-5994
progress 0.000000Tprogress 2026-12-30T10:41:05Z: fix branch fix/alt-toc-lazy-semantics-5994 (test 509ded2d3, fix 914665d35); running flutter test -j 2 test/text_book on branch and base (worktree ../base). next: suite counts, patched-SDK numbers after fix, merge-tree, prbody
progress 2026-12-30T11:05:10Z: branch head 17c3d637d, 5 commits; post-fix measurements done (scroll 32 vs 5379; tiles 16 vs 1001). next: suite counts, prbody
heartbeat 2026-12-30T11:12:43Z: final suites running (branch head 17c3d637d vs base); BODY/VERDICT/TABLE drafted in container, next: push prbody/sem5994-fix
done: prbody/sem5994-fix 72fa706 (branch fix/alt-toc-lazy-semantics-5994 @ 17c3d637d) 2026-12-30T11:26:40Z
