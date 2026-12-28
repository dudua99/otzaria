claim: fix-8349s
at: 2026-12-28T08:12:43Z
what: new after-captures for PR #8349 (notes/new28.md 8349s)
instructions: notes/new28.md 8349s + notes/linuxshots/SHOTS.md
wip: wip/fix-8349s
progress 2026-12-28T08:17:04Z: env ready (flutter 3.50.1, WPE+lunar libs, lib v41 downloading). harness = qa-shots/8333-real:shots_8333a_test.dart, PHASE=after on PR head b1c0f10ae.
next: flutter test integration_test/shots_8349s_test.dart -d linux --dart-define=SHOTS_DIR=... --dart-define=PHASE=after
heartbeat: 2026-12-28T08:32:07Z (loop)
heartbeat: 2026-12-28T08:47:09Z (loop)
done: prbody/8349s-fix a2312847039677569edcd8601042f4130a4a2e88 (shots qa-shots/8333b-real e2b2bf74c)
