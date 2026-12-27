claim: qa-re8304
time: 2026-12-27T03:52:34Z
worker: 00-W1
what: independent QA of prbody/re8304-fix (library psl/target-layouts-re8304 + app fix/scrollbar-thumb-stable-on-estimate-8037-v4)
instructions: QA.md + notes/re8304.md + WORKER.md
wip: wip/qa-re8304 (none yet)
done so far:
- 03:57Z env: Flutter 3.50.1, apt gtk deps; worktrees /tmp/w/{psl,app,dev}; app uses local package_config -> /tmp/w/psl (pubspec override, pubspec restored)
next: run scrollbar test file on branch / #8304 code / dev; own adversarial tests (same-layout scroll+estimate, jump before frame, wheel/drag/keys/track, separated+reverse, header anchoring, list swap, cost), library tests, related suite
- 04:09Z wip: wip/qa-re8304 3d8443c (qa_re8304_test.dart = own tests; run: copy into app test/widgets, flutter test --plain-name QA)
- branch scrollbar tests 87/87; library tests 639 pass/44 skip
- FINDING QA10: in-place jump (restoreAnchor / settle in reading_segment_navigation) counts a target layout but sends no ScrollMetricsNotification; the next pure estimate change is seen as a jump -> thumb moves 99px, content 0
next: library fix: count only target layouts that move the viewport (correction / leading-space relayout), + library test; app test from QA10; rerun suites
- 04:12Z library fix pushed: psl/target-layouts-re8304 444a4edf0 (count only layouts that move the viewport; +test, fails on de174a405)
- app test pushed: fix/scrollbar-thumb-stable-on-estimate-8037-v4 9f628127d (88/88 with fixed lib; fails with de174a405)
- related suite running: bash /tmp/w/suite.sh (288 files from /tmp/w/related.txt; branch then dev)
next: suite counts; full library tests on 444a4edf0; analyze/format/ui_lint; merge-tree; BODY/VERDICT + patch
- 04:18Z real-app probe running: /tmp/w/drive.sh (dev=/tmp/w/rd @51519e9ca, branch=/tmp/w/rb @9f628127d + psl 444a4edf0 via package_config), harness thumb_probe_test.dart (will be in wip), library v41 db, WPE sdk per SHOTS.md
heartbeat: 2026-12-27T04:27:16Z (loop, related suite running: bash /tmp/w/suite.sh)
- 04:35Z real app round 1 (in wip probe_round1): dev thumb moves ~10px with text anchor fixed (2498:79) x3; branch 0.0 x3. round 2 (more books + wheel) running: drive.sh dev2/branch2
- base: branch test file on dev = 71 pass / 17 fail
heartbeat: 2026-12-27T04:42:19Z (loop, related suite running: bash /tmp/w/suite.sh)
- 04:55Z round 2 done (wip probe_round2): dev SA 9.9px / Yevamot 18.5px with text still, branch 0.0; wheel never against direction. branch suite 4763/2 skip/0 fail. library 640/44/0. draft BODY at /tmp/w/pb (container only)
next: dev suite counts (running), then push prbody/re8304-qa
heartbeat: 2026-12-27T04:57:21Z (loop, related suite running: bash /tmp/w/suite.sh)
heartbeat: 2026-12-27T05:12:24Z (loop, related suite running: bash /tmp/w/suite.sh)
heartbeat: 2026-12-27T05:27:26Z (loop, related suite running: bash /tmp/w/suite.sh)
done: prbody/re8304-qa 9b2a98c (2026-12-27T05:29:03Z) READY + NEEDS LIBRARY MERGE psl/target-layouts-re8304 @ 444a4edf0; app branch @ 9f628127d
