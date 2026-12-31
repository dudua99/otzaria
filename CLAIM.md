claim: fix-union32
worker: 00-C
time: 2026-12-31T16:27:04Z
what: union32 (notes/dec31.md section union32): merge all open dudua99 PRs on newest dev locally, report conflicts + analyze + full suite failures.
instructions: notes/dec31.md union32 + FIX.md
wip: wip/fix-union32 (not yet)
done so far:
- claimed
next: list open PRs of dudua99 in Otzaria/otzaria, fetch, merge one by one onto upstream/dev
heartbeat: 2026-12-31T16:29:47Z
wip: wip/fix-union32 f58df41e4 (same as tmp/union32): 29 PRs merged on upstream/dev 7c7efc06c, ascending PR order
done so far:
- PR list (38 open by dudua99, minus 9 a11y) = 29; none conflicts with dev alone
- textual conflicts: #8599 x #7417 in lib/tabs/reading_screen.dart (resolved); #8620 x #8510 talmud_daf_view.dart -> pager moved (ported into talmud_daf_pager.dart + _context_menu.dart)
next: flutter 3.50.1 at /opt/fl/flutter; pub get; flutter analyze; full test suite on union and on dev (base worktree)
