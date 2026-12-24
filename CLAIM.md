claim: fix-btn-tabs2
time: 2026-12-24T10:50:46Z
worker: 99-U7
instructions: WORKER.md + notes/round24.md + notes/btn.md section 0 + notes/btn-tabs2.md
next: read notes, measure
heartbeat: 2026-12-24T10:56:56Z
done so far:
- env: flutter 3.50.1 at /root/sdk/flutter, probe env (setup_linux_probe_env.sh after apt-get update), library v44 fetched (no index)
- widget test: strip rebuild on switch ≈ 29 widgets per tab (3 tabs 251, 15 tabs 531, 40 tabs 1256), all strip items rebuilt
next: profile build + probe with by-type counter (probe-local.diff from prbody/btn-reader-fix) on tabs_test.dart switch
