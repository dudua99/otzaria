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
progress 2026-12-31T14:59:12Z: wip: wip/fix-speeddaf31 (measuredaf/: scenario, patches, dev-normal.tsv). Branch perf/daf-3112 pushed: d685b8be3 count test (fails on dev: 82 vs 6 version checks), 97e9b0d10 fix (DafOutputPolicy.include/protectionOf: PRAGMA data_version per run -> per source; 14% of UI CPU in 20 page turns, profile in measuredaf).
running: weak dev 3 runs (--warm 1 --no-build, QUIET_NO_LAG=1) -> /root/work/data/dev-weak.tsv
next: build branch, after-normal (3 runs, same flags as dev-normal: no QUIET flag) + after-weak; tzurat_hadaf tests branch vs base; analyze/format/ui_lint; merge-tree open PRs; prbody.
heartbeat: 2026-12-31T14:59:27Z (loop)
heartbeat: 2026-12-31T15:14:30Z (loop)
heartbeat: 2026-12-31T15:29:32Z (loop)
takeover: 2026-12-31T17:32:19Z from 7596b33 by worker 00-B (no heartbeat since 15:29Z)
next: fetch wip/fix-speeddaf31 + perf/daf-3112, set up v45 + probe, continue from 'next' above
progress 2026-12-31T17:33:14Z: v45 fetch running (/root/fetch45.sh), probe overlay (action-probe f1509e686 + quiet.patch + measure_counters.patch + daf_test) applied in /root/app (branch 97e9b0d10) and /root/appdev (aa70ad07f); profile builds running. Machine differs (2.3GHz) -> dev re-measured here.
next: tests test/tzurat_hadaf branch vs base; then runs: --only 'open בראשית fixed page,turn 20 pages' normal+weak x3 dev and branch (--no-build)
progress 2026-12-31T17:41:41Z: tests test/tzurat_hadaf + plugin_bridge_reader_fixed_page: branch 707/8 skip/0 fail, base aa70ad07f 706/8/0. count test fails on base (82 vs 6). format clean; merge-tree clean vs dev 7c7efc06c and no open PR touches the 2 files. v45 ready. both profile builds done.
running: /root/measure_daf.sh (dev+fix, normal+weak, 3 runs, --only open+turn20) -> /root/mres
next: compare_action_probe.py, flutter analyze, push results to wip, prbody/speeddaf31-fix
heartbeat: 2026-12-31T17:59:15Z normal done (no measurable diff: turn20 ui_cpu 2034 vs 2098 ms warm median); weak running
done: prbody/speeddaf31-fix 56ef9b4af (2026-12-31T18:06:54Z)
