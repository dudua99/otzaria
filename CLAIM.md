claim: fix-winreader30
time: 2026-12-30T18:33:29Z
worker: U10
instructions: notes/winacc30.md part C (audit, no code), TABLE.tsv
what: UIA audit of the real app on windows-2025 runner
wip: wip/fix-winreader30 0d642ec1d
done so far:
- probe: integration_test/winreader30_uia_audit_test.dart (full app on PerfFixture, stages library/findref/reader/contextmenu/dialog/snack/commentary/inbook/search/settings/pdf) + tool/winreader30_uia_dump.ps1 (UIA control view dump + real keys, focus, caret)
- windows run 52814771320 on tmp/winreader30-1; results go to branch tmp/winreader30-out-<run id>
next: read results, write TABLE.tsv + BODY.md, prbody/winreader30-fix
heartbeat: 2026-12-30T18:37:40Z
heartbeat: 2026-12-30T18:48:53Z run 52814771320 at the audit step
heartbeat: 2026-12-30T19:04:48Z waiting audit step
heartbeat: 2026-12-30T19:18:31Z waiting audit step
heartbeat: 2026-12-30T19:35:07Z run1 harness invalid (UIA tree 2 nodes under integration test); run 52823510133 drives real profile exe
heartbeat: 2026-12-30T19:51:09Z run 52823510133 driving
heartbeat: 2026-12-30T19:59:49Z run 52827758556 (UIA3); engine has no FLUTTER_ENGINE_USE_UIA -> MSAA only
heartbeat: 2026-12-30T20:15:42Z run 52827758556 driving
heartbeat: 2026-12-30T20:19:54Z run 52832086244 (UIA3 fixed + MSAA walk)
heartbeat: 2026-12-30T20:32:04Z run 52832086244 building
done: prbody/winreader30-fix 38fcac1 (2026-12-30T20:46:21Z); wip/fix-winreader30 f76b91850
