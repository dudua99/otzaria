claim: 2026-12-29T10:51:25Z worker 99-U10
doing: work on re7915s per FIX.md + notes/new29b.md
wip: wip/fix-re7915s
instructions: notes/new29b.md "Shots rows" + notes/linuxshots/SHOTS.md + REAL SHOTS comment in prbody/re7915-qa BODY.md
done so far:
- 2026-12-29T10:54:16Z env setup started (Flutter 3.50.1, apt deps, library v44-20261218123905 DB download)
- BEFORE = upstream/dev 8a2758fb2; AFTER = 2f553ff46..6bf260199 cherry-picked cleanly onto it -> local 858c395e1
next: build Linux app, let the new engine build the v44 index (~8 min), harness integration_test/shots_7625_test.dart
next (running 2026-12-29T11:02:16Z): BEFORE phase build+index+shots: cd /tmp/w/app (dev 8a2758fb2 detached) && flutter test integration_test/shots_7625_test.dart -d linux --dart-define=SHOTS_DIR=/tmp/w/shots_before --dart-define=PHASE=before
heartbeat 2026-12-29T11:17:03Z: BEFORE run indexing v44 4837/8372 at 10 min; harness in wip/fix-re7915s 14c284133
done: prbody/re7915s-fix deadc025e 2026-12-29T11:37:57Z; shots qa-shots/re7915s-real 5d2d81667
