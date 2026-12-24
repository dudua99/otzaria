claim: fix-btn-harness
time: 2026-12-24T07:28:22Z
worker: 99-U10
instructions: WORKER.md + notes/btn-harness.md + notes/round24.md + notes/btn.md
next: read notes, design action probe
heartbeat: 2026-12-24T07:34:21Z
wip: wip/fix-btn-harness be262eb4f
done so far:
- tool/perf_probe/fetch_real_library.sh (v44 DB verified via release .manifest.json; index downloading), setup_linux_probe_env.sh (rc=0 on this container)
- integration_test/support/action_probe.dart: engine (reaction/content/quiet/ui block/frames/rebuilds via FlutterTimeline in profile/cpu+io from /proc tree/idle)
- weak = cgroup v1: cpu.cfs_quota_us 40000/100000, cpuset 0, memory 4G (works here)
next: profile build of smoke scenario, runner run_action_probe.sh, compare_action_probe.py, 12 example actions, tables weak+normal
heartbeat: 2026-12-24T08:15:52Z
- engine switched to WidgetsFlutterBinding+LiveWidgetController (test binding gave semantics + ~10 empty frames/s idle); real app runs on v44 with index; iterating on scenario finders (/home/user/ap/ex1.log)
next: all 12 actions green, then runs weak+normal, noise, busy-loop proof
heartbeat: 2026-12-24T08:48:53Z
- 7/12 actions measured in the real app (normal); runs going: /home/user/ap/final (normal runs 2 + count-builds, then weak runs 1 + idle 30)
- re-run: tool/perf_probe/run_action_probe.sh --cpu normal --runs 2 --warm 1 --count-builds --library-cache <cache> --out normal.tsv
next: tables, VERDICT, push perf/action-probe-btn + prbody/btn-harness-fix
heartbeat: 2026-12-24T09:19:07Z
- final branch perf/action-probe-btn 7bdcdab4a pushed; normal table done (10/12); weak run in progress (/home/user/ap/final/weak.*)
next: push prbody/btn-harness-fix with VERDICT/BODY/tables/TSV
done: prbody/btn-harness-fix b4193998e (READY, perf/action-probe-btn 7bdcdab4a; busy-loop proof and 2 scenario finders left for the next unit) 2026-12-24T09:26:27Z
