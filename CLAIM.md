claim: fix-8126
time: 2026-12-23T18:43:00Z
worker: 99-U7
instructions: WORKER.md + FIX.md + notes/8126.md
plan: implement #8126 (go to commentator button)
progress 2026-12-23T18:47:09Z: design: CommentatorsSelectionPanel gets onJumpToCommentator + jumpTargets (selected commentators only; disabled+tooltip when no text in current section). Wiring: CommentaryListBase filter (side) -> close filter + scrollToCommentator; commentators tab -> _commentaryKey.scrollToCommentator; below mode -> CommentatorsListView -> TabbedCommentaryPanel -> SplitedViewScreen notifier -> CombinedView reuses onCommentatorPicked path (_revealCommentaryCardBelow). branch feat/jump-to-commentator-8126 (local, not yet pushed)
next: write panel widget test (fails on dev), then implement.
