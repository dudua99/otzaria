claim: fix-daf8608 by worker 00-E at 2026-12-31T13:47:26Z
instructions: /tmp/FIX.md + notes/dec31.md section daf8608
plan: check PR #8577 first, then widget test single first page -> spread, fix, shots.
heartbeat: 2026-12-31T13:55:56Z
done so far:
- flutter 3.50.1 at /home/user/flutter; probe test test/tzurat_hadaf/daf_book_first_turn_test.dart (local): equal page aspects -> no jump; first page with a different aspect + fit page -> spread [1,2] painted at the old scale during the whole turn, then snaps to the new fitPage after DafBookTurn ends (talmud_daf_view.dart _onState: _applyFit only in .then of _bookTurn.turn).
next: check real v45 aspect of Shemot pages (download running), probe on PR #8584 head (touches same code), decide fix / WAIT 8577.
takeover: 2026-12-31T15:11:23Z from 58241605e by worker 00-G (stale, no heartbeat 75 min, no wip branch)
instructions: FIX.md + notes/dec31.md section daf8608
next: re-check PR #8577/#8584 overlap, widget test first page -> spread on upstream/dev 7c7efc06c
heartbeat: 2026-12-31T15:16:01Z
wip: wip/fix-daf8608 dc1c8967f (branch fix/book-view-first-turn-jump-8608 on upstream/dev 7c7efc06c)
done so far:
- failing test committed: test/tzurat_hadaf/talmud_daf_view_test.dart 'turning from a first page of another size does not jump' (3 cases fail on dev: fit page scale 1.0 vs 0.84, fit width dy 40.75)
- linux test needs: apt-get install libgtk-3-dev (super_native_extensions rust build)
next: fix in talmud_daf_view.dart _onState.update(): _applyFit before the turn captures the new spread, drop the .then(_applyFit)
