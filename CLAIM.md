claim: fix-btn-nav2
worker: 99-U1
started: 2026-12-24T18:10:45Z
what: btn-nav2 resume per HANDOVER 24.12 20:15 in notes/btn-nav2.md (previous log claim-old/fix-btn-nav2-2412-3)
instructions: WORKER.md + notes/btn-nav2.md + notes/round24.md + notes/btn.md
wip: wip/fix-btn-nav2 d04065d5c (= branch perf/side-pane-reader-rebuild-btn-nav2)
next: (1) env setup (flutter, v44, probe); weak 'drag nav panel edge' 3 launches a side; (2) prbody/btn-nav2-fix

heartbeat: 2026-12-24T18:14:33Z
done so far: env ready (flutter 3.50.1, v44 + index, probe 68c650bb3, m/nav_test.dart with the drag action) in /root/nav2 (branch d04065d5c, lib reverted to 321f6da86 for before)
running: build + tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/nav_test.dart --cpu weak --runs 5 --warm 2 --only "drag nav panel edge" --out /root/m/before-drag-weak.tsv
next: same on branch lib (after, this container), compare with med2.py, write prbody

heartbeat: 2026-12-24T18:23:37Z before-drag-weak done (m2/, this container); running after (branch lib) same command -> m2/after-drag-weak.tsv
heartbeat: 2026-12-24T18:26:10Z (loop)

heartbeat: 2026-12-24T18:31:41Z after-drag-weak done (m2/): weak drag times within noise (pooled ui_cpu 670 -> 782, cold 829 -> 795, warm 642 -> 672). running: --count-builds weak 2 launches after then before -> m2/*-drag-weak-builds.tsv
heartbeat: 2026-12-24T18:41:12Z (loop)

done: prbody/btn-nav2-fix a30b427 (NOT READY / OWNER DECISION: normal-only win; weak drag within noise; branch perf/side-pane-reader-rebuild-btn-nav2 @ d04065d5c) 2026-12-24T18:42:44Z
heartbeat: 2026-12-24T18:56:15Z (loop)
heartbeat: 2026-12-24T19:11:17Z (loop)
