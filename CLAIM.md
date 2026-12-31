claim: fix-daf8608 by worker 00-E at 2026-12-31T13:47:26Z
instructions: /tmp/FIX.md + notes/dec31.md section daf8608
plan: check PR #8577 first, then widget test single first page -> spread, fix, shots.
heartbeat: 2026-12-31T13:55:56Z
done so far:
- flutter 3.50.1 at /home/user/flutter; probe test test/tzurat_hadaf/daf_book_first_turn_test.dart (local): equal page aspects -> no jump; first page with a different aspect + fit page -> spread [1,2] painted at the old scale during the whole turn, then snaps to the new fitPage after DafBookTurn ends (talmud_daf_view.dart _onState: _applyFit only in .then of _bookTurn.turn).

takeover: 2026-12-31T15:11:23Z from 58241605e by worker 00-G (stale, no heartbeat 75 min, no wip branch)
instructions: FIX.md + notes/dec31.md section daf8608

heartbeat: 2026-12-31T15:16:01Z
wip: wip/fix-daf8608 dc1c8967f (branch fix/book-view-first-turn-jump-8608 on upstream/dev 7c7efc06c)
done so far:
- failing test committed: test/tzurat_hadaf/talmud_daf_view_test.dart 'turning from a first page of another size does not jump' (3 cases fail on dev: fit page scale 1.0 vs 0.84, fit width dy 40.75)
- linux test needs: apt-get install libgtk-3-dev (super_native_extensions rust build)

heartbeat: 2026-12-31T15:17:00Z
- fix committed 88e54dc55 on wip/fix-daf8608 (applyFit inside update() before the turn's after-capture; .then removed); new test passes
next: related tests branch vs base (worktree /home/user/base), analyze, ui_lint, merge-tree with open PRs (#8577 #8584 touch same file), then real shots with library v45 Shemot
heartbeat: 2026-12-31T15:20:58Z
- final local fix 61fb5d702 on wip/fix-daf8608-2 (keeps the .then(_applyFit) to avoid conflict with PR #8610; adds _applyFit in update()). merge-tree: only PR #8510 (our split PR, moves the file) conflicts. analyze/format clean.
next: tests running: /home/user/branch_tests.log and /home/user/base_tests.log (flutter test -j 1 test/tzurat_hadaf), then shots with v45 Shemot
heartbeat: 2026-12-31T15:24:01Z
- branch fix/book-view-first-turn-jump-8608 @ 61fb5d702 pushed (2 commits over dev 7c7efc06c)
- tests: test/tzurat_hadaf branch 677 pass 8 skip 0 fail, dev 674/8/0; text_book_bloc + fixed_page_reader_responsive 71/71 both. ui_lint rc 0.
next: real shots (Shemot v45, book view, fit page, turn from first page): shot test at /home/user/shots/shots_8608_test.dart (local); then prbody/daf8608-fix

takeover: 2026-12-31T16:53:13Z from 01e11d76b by worker 00-F (stale, no heartbeat 75 min)
instructions: FIX.md + notes/dec31.md section daf8608
next: real shots (SHOTS.md) before/after, then prbody/daf8608-fix
heartbeat: 2026-12-31T16:57:42Z
- env ready at /home/user/work (flutter 3.50.1, WPE, v45 library seforim-schema8 sha ok), worktree /home/user/app @ 61fb5d702
next: harness integration_test/shots_8608_test.dart (Shemot, cover layout, fit page, timeDilation for mid-turn shot), before=7c7efc06c after=61fb5d702
heartbeat: 2026-12-31T17:05:11Z
- real app (Linux, v45, Shemot, window 1600x1000) on dev 7c7efc06c: book view fit page / fit width, first page -> [ב,ג] and back: transform scale/dx/dy identical every frame (0.8372/124.2/0 and 1/0/0). So the zoom jump that the widget test models does NOT happen with Shemot here; measuring page rects per frame + "book view just chosen" path now.
heartbeat: 2026-12-31T17:14:40Z
- FOUND (real app, dev, frame sequence of a 16x slowed turn, numeric diffs only): forward turn from the first page: the new right page ב appears in the empty right slot ~5 frames BEFORE the leaf animation starts (left slot unchanged). Cause: ColoredBox(readerBackground) is outside DafBookTurn's RepaintBoundary, so the snapshot of a single first page is transparent in the empty slot and the live new spread shows through. Back turn is smooth. The old wip fix (_applyFit) is a no-op for Shemot (scale identical) -> dropping it.
- candidate: ColoredBox inside DafBookTurn child, local branch fix/book-view-first-turn-flash-8608 (not pushed yet), real-app check running (phase cand-v)
heartbeat: 2026-12-31T17:23:28Z
- NEW branch fix/book-view-first-turn-flash-8608 @ d2e8d36f9 (c2e74bc21 test fails on dev: 485570 transparent px; d2e8d36f9 fix: ColoredBox(readerBackground) inside DafBookTurn child). Pushed, also wip/fix-daf8608-3.
- real app cand-v sequence: right slot unchanged until the leaf reaches it; first/last frames identical to dev. Frames in container /home/user/work/seq_*-v (to be pushed as qa-shots/8608-real).
- running: /home/user/work/tests.sh (flutter test -j 1 test/tzurat_hadaf on branch /home/user/app and base /home/user/base)
next: analyze/format/ui_lint, merge-tree vs open PRs, shots branch, prbody/daf8608-fix
done: prbody/daf8608-fix eb1018eca (READY, branch fix/book-view-first-turn-flash-8608 @ d2e8d36f9, shots qa-shots/8608-real @ ff1e22790) 2026-12-31T17:29:20Z
