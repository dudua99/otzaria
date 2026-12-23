claim: fix-8051g
time: 2026-12-23T20:16:54Z
worker: 99-U9
instructions: WORKER.md + FIX.md + notes/8051g.md + prbody/8051r-qa
will: finish #8051 fix on fix/search-dialog-focus-8051 (deferred book focus request under open dialog)
next: read prbody/8051r-qa
progress 2026-12-23T20:24:04Z:
wip: wip/fix-8051g (pending first push)
done so far:
- history: early request since c5fa71e90 (2025-12-01 gaon-gadol "תיקון לקיצורי מקשים", restoreFocus on Screen.reading -> requestBookContentFocus); b1451ff6f (2026-04-19 y-ploni) kept node.requestFocus unconditional; f45b2f227 (2026-12-09 ypl) added requestFocus flag. Never guarded for an unattached node or an open dialog.
- FocusAttachment.detach() does NOT clear node.context -> use node.parent != null (Flutter's exact deferral condition) instead of node.context != null.
- tests added to test/text_book/view/text_book_screen_actions_test.dart group '#8051' (real TextBookScreen, loading->loaded, _FocusDialog with DialogFocusRestorerMixin)
next: apt gtk deps installing; run the group on branch (expect fail), then fix in focus_repository.dart requestBookContentFocus
progress 2026-12-23T20:29:58Z:
wip: wip/fix-8051g c599b3203c82df9502c3ca540bd02b4fa98ef7b6
- test commit e36ea5a11 (fails on branch: 2/3 — dialog case + attached-under-dialog), fix commit on top (3/3 pass). Fix: requestBookContentFocus: if (requestFocus && node.parent != null && !_dialogOwnsFocus).
- RUNNING: /home/user/runs/suite.sh (test/core navigation text_book/view find_ref search, -j 1) on branch and on upstream/dev worktree. Re-run: same command list.
next: compare suite counts; ui_lint; real-app harness of 8051r (integration_test/focus_8051_test.dart from prbody/8051r-qa) if setup fits; BODY/VERDICT; push commits to fix/search-dialog-focus-8051
progress 2026-12-23T20:40:46Z:
- real-app env ready on this container (Xvfb :99, WPE SDK + lunar libs, library v41 db+index sha ok). Worktree /home/user/app = branch HEAD + DELAY-local.patch + 8051r harness (uncommitted).
- RUNNING /home/user/runs/routes.sh fix (AB, C x3, D x3, N, nodelay SAO x5). Unit suites running too (branch core: 2 app_paths failures, env/root — compare dev).
next: collect logs -> table; dev nodelay SAO for comparison; ui_lint; BODY/VERDICT; push to fix/search-dialog-focus-8051 + prbody/8051g-fix
heartbeat: 2026-12-23T20:45:01Z (loop)
heartbeat: 2026-12-23T21:00:04Z (loop)
progress 2026-12-23T21:08:16Z:
- real app on fix: A 3/3 KEPT, B 3/3 KEPT, C 2/3 KEPT (C1: focus stayed in dialog, 2 keys of 456 dropped under CPU load -> rerun C4 queued), N 2/2 READER, D(tab-bar) runs INVALID (C runs left 1 saved tab) -> setup + D_KEY runs queued in /home/user/runs/after.sh, then dev nodelay SAO + dev AB on same tree.
- suites: core branch 1530/-2 vs dev 1526/-2 (same app_paths root failures), navigation 768/-1 both (same root failure).
- BODY draft at /home/user/runs/BODY.md (container only)
heartbeat: 2026-12-23T21:15:07Z (loop)
heartbeat: 2026-12-23T21:30:10Z (loop)
heartbeat: 2026-12-23T21:45:13Z (loop)
done: prbody/8051g-fix 7e78d9969764cbe7d24edc6e30cf16ccbc5883d8 (READY; branch fix/search-dialog-focus-8051 @ c599b3203) 2026-12-23T21:51:17Z
