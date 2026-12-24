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
heartbeat: 2026-12-24T10:02:39Z
- normal run 1 done: switch tab rebuilds 4,291 (3 tabs) / 5,141 (15) / 9,177 (40); reopen 8,497 / 10,306 / 13,407; UI block switch ~45 / ~97 / ~85 ms. Tab strip (custom_title_bar _buildTab) rebuilds every tab item on a switch (~200 widgets/tab) — candidate, but structural; likely SCOUT DONE with it as "next".
- key handlers: map lookups + ~25 string matches per key-down: not a candidate.
next: normal run 2 finishing (/home/user/ap/normal.tsv), then weak run (--cpu weak --runs 1 --warm 2 --count-builds --out /home/user/ap/weak.tsv), ledgers, prbody/btn-tabs-fix SCOUT DONE
heartbeat: 2026-12-24T10:09:24Z
- normal.tsv (2 launches) + FILES.tsv/ACTIONS.tsv in wip/fix-btn-tabs; weak run going (/home/user/ap/weak.log)
next: weak numbers, prbody/btn-tabs-fix SCOUT DONE
heartbeat: 2026-12-24T10:25:14Z
- weak run done (weak.tsv); switch UI block weak 126/113/313 ms for 3/15/40 tabs. VERDICT draft = SCOUT DONE (strip rebuild candidate = next). Rerunning close tab 15/40 (normal+weak) with a rebuilt binary.
next: add close numbers, push prbody/btn-tabs-fix
done: prbody/btn-tabs-fix 188d7c8b5 SCOUT DONE 2026-12-24T10:34:05Z
