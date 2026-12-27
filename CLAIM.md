claim: fix-8333a
started: 2026-12-27T12:54:29Z
worker: 00-W2
instructions: FIX.md + QUEUE row 8333a + prbody/8333-fix BODY option A
wip: wip/fix-8333a (none yet)
next: read prbody/8333-fix, implement message + tooltip + doc line
heartbeat: 2026-12-27T13:04:04Z
wip: wip/fix-8333a 64ceb997d (test 04d7a4dd8 + fix)
done so far:
- failing tests: repository_test "issue #8333" (link+copy notice text), panel_test "מסד כפול" (chip tooltip) - fail on dev e34af2750
- fix committed: _slugHolder + AttachResult.conflict + message + chip tooltip + en arb + docs line
next: related tests branch vs base (list: test files importing touched files + test/settings/l10n + test/attached_libraries), ui_lint, merge-tree vs open PRs, real shots
heartbeat: 2026-12-27T13:14:29Z
done so far (2):
- branch related suite (54 files: test/attached_libraries, test/settings/l10n, every test importing the touched files): +1769 ~16 -0
- ui_lint: no new; merge-tree vs 62 open PRs: no new conflict
running: base suite in ../base (worktree of upstream/dev); real-app AFTER shots: bash /tmp/env/run_phase.sh after (harness integration_test/shots_8333a_test.dart, local only)
next: BEFORE shots on upstream/dev, push qa-shots/8333-real, prbody/8333a-fix
