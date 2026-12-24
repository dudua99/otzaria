claim qa-size-growth by worker 99-U1 at 2026-12-24T18:01:36Z
instructions: QA.md + notes/size-growth-qa.md (HANDOVER 20:05: continue from wip/qa-size-growth)
wip: wip/qa-size-growth
done so far: (see HANDOVER in notes/size-growth-qa.md)
next: setup Flutter, fetch wip/qa-size-growth, run existing tests branch vs dev
heartbeat: 2026-12-24T18:06:29Z Flutter 3.50.1 + v42 fresh + patch 42-43 downloaded; re-running chain to rebuild swollen43/compact43 (harness wip/qa-size-growth qa_sg_chain_test.dart). next: existing tests br vs dev, reader timing alternating, weak copy+reader latency, cut tests.
heartbeat: 2026-12-24T18:14:03Z wip f01e7b9: chain rebuilt, reading speed swollen vs compact equal (12 alternating rounds). Running e2e via applyDeltaPlan (test/_qa/qa_e2e_test.dart in wip, env SG_DIR SG_DB=v42 SG_STEPS="42-43:4424515584,43-44:4441571328"). next: existing tests br vs dev, weak profile copy + reader latency during copy, cut tests (kill -9, tmpfs full).
heartbeat: 2026-12-24T18:22:45Z wip a4bf18a: e2e through applyDeltaPlan PASS (compact + next patch MATCH). Running existing tests (runtests.sh in wip). next: weak copy + reader latency, cuts, verdict.
heartbeat: 2026-12-24T18:29:07Z wip 64e1eb2: tests same as dev, kill -9 + startup cleanup OK. Running disk-full (tmpfs) via applyDeltaPlan. next: weak copy timing (cgroup), verdict.
heartbeat: 2026-12-24T18:42:45Z disk-full + normal timing done; running weak copy (weak.sh, cgroup cpu 40% 1 core, blkio 100MB/s, mem 3G) - may take 10+ min. next: verdict + body.
done: prbody/size-growth-qa d43d496 (READY; evidence wip/qa-size-growth b8e5c9d) 2026-12-24T18:48:34Z
