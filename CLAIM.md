claim: fix-8126
time: 2026-12-23T18:43:00Z
worker: 99-U7
instructions: WORKER.md + FIX.md + notes/8126.md
plan: implement #8126 (go to commentator button)
progress 2026-12-23T18:47:09Z: design: CommentatorsSelectionPanel gets onJumpToCommentator + jumpTargets (selected commentators only; disabled+tooltip when no text in current section). Wiring: CommentaryListBase filter (side) -> close filter + scrollToCommentator; commentators tab -> _commentaryKey.scrollToCommentator; below mode -> CommentatorsListView -> TabbedCommentaryPanel -> SplitedViewScreen notifier -> CombinedView reuses onCommentatorPicked path (_revealCommentaryCardBelow). branch feat/jump-to-commentator-8126 (local, not yet pushed)
next: write panel widget test (fails on dev), then implement.
progress 2026-12-23T18:54:45Z: wip: wip/fix-8126 7b286c78f (commit1 tests f7d09bfdc, commit2 fix). New tests pass (panel 5, list-base 2, helper 2). Env: apt libgtk-3-dev + rustup 1.99.0 needed for flutter test (super_native_extensions).
next: run related tests branch vs base, ui_lint, merge-tree vs open PRs (#8118 #7801), real shots (notes/linuxshots/SHOTS.md), then prbody.
progress 2026-12-23T18:56:45Z: ui_lint 0 new; merge-tree vs 51 open PRs: no new conflicts. Running: related suites (test/text_book test/widgets/lists test/book_common) on branch -> /tmp/w/branch.log; shots env setup (WPE, lunar libs, libjpeg62, library v41).
next: base suite run in ../base worktree, then real shots (integration_test/shots_8126_test.dart, Bava Batra side pane: list with button, pane after jump; 1280x800 + 1024x700 before/after).
heartbeat: 2026-12-23T19:11:47Z (loop)
progress 2026-12-23T19:18:16Z: real shots done: qa-shots/8126-real eaf28647c7a617f34663d1f436eb4d575bb3f025 (before/after side 1280x800+1024x700, after-only below mode). BODY draft in session. Waiting: related suites branch (/tmp/w/branch.log) + base (../base).
next: fill suite counts, push fix branch feat/jump-to-commentator-8126 + prbody/8126-fix.
heartbeat: 2026-12-23T19:26:50Z (loop)
heartbeat: 2026-12-23T19:41:52Z (loop)
done: prbody/8126-fix 57c55c0b4 (READY; branch feat/jump-to-commentator-8126 @ dd035a92e; shots qa-shots/8126-real eaf28647c) 2026-12-23T19:45:55Z
