claim: 2026-12-26T21:07:23Z worker 00-A
instructions: FIX.md + notes/in/8234.md
next: read notes, recheck, reproduce
wip: wip/fix-8234 (pending)
instructions: FIX.md + notes/in/8234.md
done so far:
- branch fix/pdf-back-history-menu-8234: test commit + fix commit (local)
next: run test on base/branch, regressions, shots
wip: wip/fix-8234 74837cb8ba33970c906ab579d440c39b35025dcc
- test fails on dev (no arrow), passes on branch
- running: flutter test -j 1 test/pdf_book test/tabs/models/reading_navigation_history_persistence_test.dart on branch + ../base
next: counts, ui_lint, real shots (SHOTS.md), prbody
heartbeat 2026-12-26T21:37:43Z: wip 3ebc81bc237919b4dc94773b65a40f92ed075ce4; 7665 guards moved 312->336 (needs maintainer decision); suites running
next: final counts, prbody NOT READY MAINTAINER DECISION + REAL SHOTS NEEDED
done: prbody/8234-fix 4ed273384d11e1775bfacb3042a5e33a0a448fb7 (branch fix/pdf-back-history-menu-8234 @ 3ebc81bc237919b4dc94773b65a40f92ed075ce4)
