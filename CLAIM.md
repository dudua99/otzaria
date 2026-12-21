claim: fix-7990 by worker 99-U8 at 2026-12-21T18:47Z
heartbeat: 2026-12-21T18:52:50Z
instructions: FIX.md + notes/7990.md + notes/in/7990.md
wip: wip/fix-7990 e990ea310
done so far:
- existing Safer mode = protectedModeEnabled + password (lib/settings/services/safer_mode_guard.dart verifySaferModePassword); used for install/export/print/file explorer, NOT for launchUrl
- test 22b45bf17 (tools_launcher_safer_mode_test 'חנות התוספים') fails on dev; format commit 52bcad72e; fix e990ea310: lib/core/external_link_launcher.dart launchExternalUrl (password before launchUrl), all ~27 launchUrl sites in 23 files routed; guard test test/core/external_link_launcher_test.dart
next: flutter analyze (whole), related suites -j 1 branch vs base, ui_lint, merge-tree, prbody
heartbeat: 2026-12-21T19:09:39Z (loop; suites: flutter test -j 1 $(cat tests3.txt) on branch then base)
heartbeat: 2026-12-21T19:24:42Z (loop; suites: flutter test -j 1 $(cat tests3.txt) on branch then base)
