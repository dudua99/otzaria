claim: 7370ci
started: 2026-12-16T13:09:17Z
worker: 00-C
task: CI fix for PR #7488 per notes/7370ci.md
instructions: FIX.md + notes/7370ci.md
wip: wip/7370ci (none yet)
next: merge fix/library-f5-refresh-7370 with upstream/dev locally, reproduce
heartbeat: 2026-12-16T13:19:33Z
done so far:
- Flutter 3.50.1 (CI version on dev), apt libgtk-3-dev needed for native build
- reproduced: PR head c5343bbf2 merged locally with upstream/dev 161265224 -> 6/6 fail at line 243 (text "2 קובצי PDF ..." not found)
next: check PR alone, bisect, root fix
heartbeat: 2026-12-16T13:24:04Z
wip: wip/7370ci 28e667063
- PR branch alone (c5343bbf2) also fails 6/6; upstream/dev passes 6/6 -> cause is PR commit ba5e32541 (report tied to completedRefreshRequestIds); test mock didn't echo request id (twin of library_reload_loading_test change)
- fix: test echoes RefreshLibrary.requestIds; pushed 28e667063 to fix/library-f5-refresh-7370 (normal push)
running: flutter test -j 1 test/library/ on local merge with upstream/dev and on base (../base worktree)
next: record counts, write prbody/7370ci-fix
heartbeat: 2026-12-16T13:41:19Z
- first suite pass: merged and base both fail only personal_books_import_service_test 'ללא הרשאת כתיבה' (root env); rerunning for exact counts (logs /tmp/*_full.log, local)
next: counts -> prbody/7370ci-fix READY 28e667063
done: prbody/7370ci-fix 651e3d26eeb2b0806e389a1af8e31978e497bb64 (fix branch head 28e667063)
