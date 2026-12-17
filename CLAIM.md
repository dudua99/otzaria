claim fix-7731
worker 00-B, 2026-12-17T22:24:04Z
will do: FIX.md + notes/7731.md (DragPreserving selection in commentary/links/PDF-commentary panels)
instructions: /tmp/FIX.md + notes/7731.md
next: read FIX.md, write failing test
2026-12-17T22:34:56Z progress
wip: wip/fix-7731 86cece0de (note: stray duplicate wip/claim-fix-7731 pushed by mistake — same sha, delete blocked by proxy; ignore)
instructions: FIX.md + notes/7731.md
done so far:
- test commit 86cece0de: shared helper test/test_helpers/selected_text_drag_keeps_selection.dart + 4 new tests (commentary list, links, PDF panel x2) FAIL on dev 796a8aa69 (selection null after press); 27 existing pass
next: replace SelectionArea with DragPreservingSelectionArea in commentary_list_base.dart:2496, links_list_view.dart:1249, pdf_commentary_panel.dart:~1292; run related tests branch+base
2026-12-17T22:37:00Z progress
wip: wip/fix-7731 bc335b7d8 (test 86cece0de + helper 574018235 + fix bc335b7d8)
done so far:
- fix bc335b7d8 (SelectionArea -> DragPreservingSelectionArea in 3 panels); new + existing tests in the 3 files: 31/31 pass on branch
- running related suite (136 test files from git grep of touched files/SelectableRegion) branch + base (../base worktree), logs /tmp/rel-branch.log /tmp/rel-base.log
next: compare counts, ui_lint, merge-tree vs open PRs, write prbody/7731-fix
heartbeat: 2026-12-17T22:52:10Z (loop)
heartbeat: 2026-12-17T23:07:13Z (loop)
2026-12-17T23:14:11Z done: prbody/7731-fix 5980355d92a1c4c5fd4193c50c38a4a880fc433a (VERDICT READY; branch fix/drag-selection-panels-7731 @ f38242d2b). heartbeat loop stopped.
