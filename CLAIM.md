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
