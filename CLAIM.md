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
