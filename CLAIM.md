claim: fix-btn-stall
time: 2026-12-24T10:50:43Z
worker: 99-U10
instructions: WORKER.md + notes/btn-stall.md + notes/round24.md + notes/btn.md
wip: wip/fix-btn-stall (not yet)
done so far:
- 2026-12-24T10:51:59Z setup started: flutter 3.50.1 in /root/flutter, setup_linux_probe_env.sh, fetch_real_library.sh --with-index; worktree on perf/action-probe-btn @ c08c19a16
next: read run_action_probe.sh (how the weak cgroup is made, how ui_block is measured); prove step 1 (cpu.stat nr_throttled/throttled_usec in the stall window)
- 2026-12-24T10:55:00Z wip/fix-btn-stall 691407fdc: probe now reports lag_run/wait/throttled per longest gap (schedstat of UI thread + cgroup cpu.stat)
next: build (findref_test.dart from prbody/btn-findref-fix) and run weak --runs 2
