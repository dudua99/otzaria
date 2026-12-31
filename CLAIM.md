claim: speeddaf31 by worker 00-C, 2026-12-31T14:09:08Z
instructions: WORKER.md + FIX.md + notes/dec31.md sections speed31, speeddaf31 + notes/round29.md perf29 rules
plan: measure fixed page shape (tzurat hadaf) with library v45 pre-release; branch perf/daf-3112
wip: none yet
done so far: claimed
next: read round29 perf29 rules, prbody/note8605s-fix, PR #8577/#8510, speed31 tooling
progress 2026-12-31T14:11:59Z: env setup done (setup_linux_probe_env OK, flutter 3.50.1 in /root/flutter, library v45 via fetch_real_library.sh with schema8 -> ~/.cache/otzaria-real-library/v45-20261229144852). Probe tools from perf/action-probe-btn @ f1509e686 + measure31/action_probe_quiet.patch overlaid in worktree /root/app (branch perf/daf-3112 from upstream/dev aa70ad07f).
PR #8510 rewrites lib/tzurat_hadaf/view/talmud_daf_view.dart (split) and #8577 touches talmud_daf_strategy/view: do not touch those files.
next: write integration_test/action_probe/daf_test.dart scenario (open Genesis fixed page, 20 page turns, zoom, scroll, commentary pane, hover), build profile, 3 runs normal+weak.
heartbeat: 2026-12-31T14:29:22Z (loop)
heartbeat: 2026-12-31T14:44:24Z (loop)
