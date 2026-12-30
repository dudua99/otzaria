claim fix-src8433 at 2026-12-30T14:30:19Z by worker 99-U8: fold the sources in the biography card (PR #8433), notes/pal30.md src8433
heartbeat 2026-12-30T14:35:27Z
instructions: FIX.md + notes/pal30.md section src8433
wip: fix/biography-source-fold-src8433 0d9fed546 (rebased PR branch on upstream/dev + test d4a2c9dd7 + fix 0d9fed546)
done so far: failing tests (fold closed by default, tap, Tab/Enter/Space, semantics expanded, second card closed) -> pass after fix; biography tests 14/14
next: related tests branch vs base, ui_lint, merge-tree; real shots per notes/linuxshots/SHOTS.md -> qa-shots/src8433-real; prbody/src8433-fix
heartbeat 2026-12-30T14:42:18Z: code done + tests counted (branch 1605/7/1 vs base 1593/7/13); now building Linux app for real shots (setup /tmp/setup_env.sh, lib v41, bio v0.6.1 staged), harness integration_test/shots_src8433_test.dart local
done: prbody/src8433-fix 9f2666118 (branch fix/biography-source-fold-src8433 @ 0d9fed546, shots qa-shots/src8433-real @ b2aba484a) 2026-12-30T14:59:26Z
