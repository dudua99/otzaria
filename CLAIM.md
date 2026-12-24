claim fix-btn-tabs
time: 2026-12-24T09:33:18Z
worker: 99-U7
will do: btn-tabs unit (every button of the tabs area), measure with the action probe
instructions: notes/btn-areas.md (btn-tabs) + notes/btn.md + notes/round24.md + prbody/btn-harness-fix
wip: wip/fix-btn-tabs
next: read notes, ledger of controls, set up harness
heartbeat: 2026-12-24T09:34:48Z
done so far:
- worktree /home/user/tabs = upstream/dev + tool files from origin/perf/action-probe-btn (uncommitted); library v44 fetched (fetch_real_library.sh, no index); setup_linux_probe_env.sh running
- scenario integration_test/action_probe/tabs_test.dart (switch/close/reopen with 3/15/40 tabs) — saved in wip/fix-btn-tabs
next: profile build + runs normal/weak (--runs 3, --count-builds), then read tabs_bloc/reading_tab_strip for rebuild work on switch
heartbeat: 2026-12-24T09:37:04Z
running: (cd /home/user/tabs; source /opt/otzaria-probe-env.sh; tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/tabs_test.dart --cpu normal --data real --runs 2 --warm 2 --count-builds --out /home/user/ap/normal.tsv) — build ~20 min + runs
heartbeat: 2026-12-24T09:49:19Z (profile build still running, normal.log)
