claim qa-btn-tabs2 — worker 99-U7, 2026-12-24T18:05:48Z (not the author of btn-tabs2-fix)
Continuing the HANDOVER in notes/btn-tabs2-qa.md (previous log: claim-old/qa-btn-tabs2-2412-3).
wip: wip/qa-btn-tabs2 @ 340cfd4f9
instructions: QA.md + notes/btn-tabs2-qa.md (HANDOVER section) + notes/round24.md + notes/btn.md
done so far: (from handover) branch @168c68a7e, 15/15 tests, related 1102/0, 20 pictures identical, normal 5+5
next: set up env (flutter, linux build, probe), rerun 'switch tab 3' 5+5 alternating
heartbeat: 2026-12-24T18:13:50Z
done so far: env set up (flutter 3.50.1 ~/sdk, setup_linux_probe_env.sh, v44 library); worktrees /tmp/w/pbase=cd5783445, /tmp/w/pbr=168c68a7e + tool/perf_probe,integration_test from perf/action-probe-btn 6c34de0b1 + tabs_test.dart from prbody/btn-tabs2-fix
running: /tmp/w/build.sh (profile build of both + warmup 'switch tab 3'), then A/B 'switch tab 3' normal 5+5 alternating (branch first in half the pairs) with --no-build --count-builds
next: A/B normal, then weak 3+3 'switch tab 3,switch tab 15', then prbody/btn-tabs2-qa
heartbeat: 2026-12-24T18:22:29Z (loop)
heartbeat: 2026-12-24T18:37:32Z (loop)
heartbeat: 2026-12-24T18:45:49Z
done so far (run 2): normal A/B 'switch tab 3' 6+6 alternating (wip/qa-btn-tabs2 run2/): rebuilds 4291->3441; warm reaction 142->158 (perm p=0.16), ui_block 49->51 (p=0.84); pooled with run1 + author ab3: reaction 155->162 p=0.20 -> not significant so far
running: /tmp/w/ab.sh weak 4+4 'switch tab 3,switch tab 15'
next: after weak, normal 3+3 with --warm 12 for more samples on 'switch tab 3'; then prbody
heartbeat: 2026-12-24T18:52:35Z (loop)
heartbeat: 2026-12-24T19:04:14Z
done so far: weak 4+4 (wip run2/weak-*.tsv): switch 3 warm reaction 353->336, ui_block 219->210, max_build 174->113; switch 15 reaction 391->310 (p<0.01), ui_block 229->194
running: /tmp/w/ab2.sh normal 4+4 --warm 10 'switch tab 3,switch tab 15' (out w10-*.tsv)
next: summarize, write prbody/btn-tabs2-qa
heartbeat: 2026-12-24T19:07:38Z (loop)
heartbeat: 2026-12-24T19:22:40Z (loop)
heartbeat: 2026-12-24T19:34:19Z ab2 4/8 launches done; merged tree /tmp/w/merged = upstream/dev 1df534c09 + branch (merge clean) for tests after ab2
heartbeat: 2026-12-24T19:37:42Z (loop)
heartbeat: 2026-12-24T19:52:45Z (loop)
heartbeat: 2026-12-24T19:55:53Z
done so far: w10 normal 4+4 (--warm 10): switch 3 reaction 167->164 p=0.78, ui_block 61->59; switch 15 ui_block 72->59 p=0.02, max_build 45->31. Pooled all normal A/B data for switch 3 (104/104): reaction 161->163 p=0.66 -> the +12 ms of run 1 is noise. wip run2/ + w10-summary.txt
running: /tmp/w/idle.sh (normal 3+3 --idle 30 after switch tab 3) because ui_cpu (15 s window, never quiet) leans +3..6%
next: idle summary, related tests on merged tree /tmp/w/merged (dev 1df534c09 + branch), prbody/btn-tabs2-qa
heartbeat: 2026-12-24T20:07:47Z (loop)
done: prbody/btn-tabs2-qa 85253cf (2026-12-24T20:12:41Z) READY
