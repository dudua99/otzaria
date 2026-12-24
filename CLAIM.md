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
- 2026-12-24T11:09:05Z FINDING: weak stalls of ~800 ms = main thread (GTK + UI isolate, comm otzaria) blocked in futex while the raster thread uses the whole cgroup quota (throttled 478 of 800 ms, raster CPU 310 ms, main ran 7 ms). Proof tsv: /home/user/runs (container) -> will be in prbody
next: gdb stack of the futex wait (catch_stack.py), then fix the tool (raster thread outside quota)
heartbeat: 2026-12-24T11:10:00Z (loop)
- 2026-12-24T11:14:00Z PROOF: gdb stacks (4/4) of the stalled main thread: GTK draw -> libflutter_linux_gtk FlView draw -> glib futex (frame_mutex / wait_for_frame), raster thread inside llvmpipe JIT code. TOOL FIX on wip/fix-btn-stall 52436e04f: weak moves io.flutter.raster to cgroup action_probe_gpu (no quota, cpus 1-3); --raster-in-quota = old.
running: w3 = findref 3 actions weak new mode 2 launches (--no-build). next: examples_test weak both modes (open text book, switch tab, history open, search submit, calendar next month), then corrected table + prbody
heartbeat: 2026-12-24T11:25:03Z (loop)
- 2026-12-24T11:33:37Z e-new done (examples 5 actions weak new mode, 2 launches); running e-old (--raster-in-quota). FF branch ready locally on top of perf/action-probe-btn e03f5e4f6 (cherry-picks 65c2a4c84..68c650bb3), not pushed yet.
next: summarize e-old vs e-new, push FF to perf/action-probe-btn, write prbody/btn-stall-fix
heartbeat: 2026-12-24T11:40:05Z (loop)
heartbeat: 2026-12-24T11:55:08Z (loop)
done: prbody/btn-stall-fix 8407e04 (SCOUT DONE; tool FF perf/action-probe-btn e03f5e4f6..68c650bb3) 2026-12-24T11:56:47Z
