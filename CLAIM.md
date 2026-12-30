claim srcalign8433
time: 2026-12-30T20:30:36Z
worker: 99-U9
instructions: FIX.md + notes/pal30.md section srcalign8433
next: read notes, reproduce
wip: wip/fix-srcalign8433 758f2854cb97cff2bbfcf257095f91dfd617f1c2 (branch fix/biography-source-label-bio29 + merge of upstream/dev 0c56c6f67)
done so far:
- probe with real fonts (Noto Sans Hebrew, Fluent, OtzariaIcons): head 89208c779 baseline diff 0 at scale 1.0/1.3, at 2.0 on windows platform label is 1.31 px lower (Row takes the label ICON baseline). 0d9fed546 (before alignment) on windows/compact density: 4.79 px = the maintainer's ~6 px picture.
next: center the row with ActionButton.inline (+chevron), links below in value column; tests with Rubik + icon fonts; real shots.
heartbeat: 2026-12-30T20:43:03Z
- fix: e012ed6a3 (test, fails on 89208c779 at text scale 3.0 by 5.4 px) + 309884f34 (icons excluded from the row baseline via _NoBaseline, ActionButton.inline + iconWidget); probe: diff 0.00 android/linux/windows x 1.0/1.3/2.0 x dpr. pushed to wip/fix-srcalign8433.
- related tests running (74 files, branch vs base 758f2854c); Linux build env ready (WPE in /opt/wpe-sdk, library v41 in ~/.local/share/otzaria, biographies v0.6.1)
next: real shots BEFORE=758f2854c AFTER=309884f34 with integration_test/shots_srcalign_test.dart (local only), then prbody.
heartbeat: 2026-12-30T20:56:33Z
done: prbody/srcalign8433-fix 6f872efa6 (branch fix/biography-source-label-bio29-align 309884f34, shots qa-shots/srcalign8433-real c6aec7ad3) 2026-12-30T21:31:15Z
