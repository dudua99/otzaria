claim: fix-btn-smart
time: 2026-12-24T10:05:38Z
worker: 99-U9
instructions: WORKER.md + notes/round24.md + notes/btn.md + notes/btn-areas.md (btn-smart) + prbody/btn-harness-fix
wip: none yet
next: read notes and harness
heartbeat: 2026-12-24T10:07:50Z
done so far:
- worktree /root/w/smart (upstream/dev, branch perf/smart-btn-smart local only) + probe files from perf/action-probe-btn uncommitted; setup_linux_probe_env.sh + fetch_real_library.sh --with-index running (logs /root/w/setup.log fetch.log)
- finding: real smart query needs the model (direct URLs in semantic_model_release.dart work) AND the v44 vectors (release vectors-daas-p256-keyed-v44-20261218123905, asset names unknown from the cloud: release pages + api.github.com are 403) -> first query / model keep-alive need a LOCAL RUN
- code reading of all 47 files (12,177 lines) split in 4 readers (repository main / view+bloc / other repository+engine / models+services) -> FILES.tsv, ACTIONS.tsv
next: collect findings, deterministic counts for UI-side candidates (rebuilds / disk writes per query), write prbody/btn-smart-fix
done: prbody/btn-smart-fix 8a6fbfb (SCOUT DONE + NEEDS LOCAL RUN for R2 warm-up) 2026-12-24T10:14:10Z
