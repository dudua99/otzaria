claim: fix-btn-launch2
worker: 00-B
started: 2026-12-25T09:10:00Z
instructions: QUEUE btn-launch2 + notes/btn.md + notes/round24.md + prbody/btn-launch-fix (FILES.tsv/ACTIONS.tsv)
next: read prbody/btn-launch-fix, setup probe in background
progress 2026-12-25T09:12:09Z: probe tool from perf/action-probe-btn f1509e686 (uncommitted in worktree); data cache v44 db+index ready; scenario integration_test/action_probe/launch2_test.dart (title history / bookmarks / workspaces / reading settings) -> wip/fix-btn-launch2.
- FILES: 98 unread files of prbody/btn-launch-fix being read in 4 groups (main.dart+main_window_screen; lib/navigation rest; lib/core/windowing; theme/tour/work_status/app_scope).
running: tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/launch2_test.dart --cpu normal --runs 5 --count-builds --out /root/w/base-normal.tsv (profile build first, ~20 min)
next: weak runs, read results, pick candidates.
heartbeat: 2026-12-25T09:27:12Z (loop)
progress 2026-12-25T09:39:39Z: FILES.tsv complete (all 100 files read, wip/fix-btn-launch2). WIN found: title bar "הגדרות תצוגת הספרים" button is a child of AppDragToMoveArea (onDoubleTap) -> every click waits 300 ms. Branch perf/title-settings-click-btn-launch2 @ bc6970359 (test d6c75c6be fails on dev, fix = drag area behind the button in a Stack, like _buildActionButtons).
- probe base normal: /root/w/base-rs-normal.tsv (custom_title_bar.dart reverted to dev for the build); first 4-action launch in base-normal-all4.tsv
next: base weak --only 'title reading settings' --no-build, then restore fix (git checkout HEAD -- lib/navigation/view/custom_title_bar.dart), after normal + weak, related tests branch vs base, BODY/VERDICT.
heartbeat: 2026-12-25T09:42:16Z (loop)
heartbeat: 2026-12-25T09:57:18Z (loop)
done: prbody/btn-launch2-fix a04f2b4532cba2ee068d7da5d901dfa65e265cbc (perf/title-settings-click-btn-launch2 @ bc6970359)
heartbeat: 0.000000Tdone: prbody/btn-launch2-fix a04f2b4532cba2ee068d7da5d901dfa65e265cbc (perf/title-settings-click-btn-launch2 @ bc6970359)
heartbeat: 2026-12-25T10:11:12Z
