claim: fix-hl8552
worker: 99-U1
started: 2026-12-30T19:44:36Z
instructions: FIX.md + notes/pal30.md section new30e (hl8552) + public issue #8552
next: read issue, reproduce on dev with the real reader
heartbeat: 2026-12-30T19:47:49Z
wip: wip/fix-hl8552 45ffc6f00 (integration_test/hl8552_probe_test.dart + .github/workflows/tmp_hl8552.yml)
done so far:
- Windows run on tmp/hl8552-run1 (dev c567e25e6, full app, v44, profile): matrix of in-book search cases; results pushed by the job to tmp/hl8552-out-<run_id>
next: read the matrix; NOT REPRODUCED table or fix
heartbeat: 2026-12-30T19:55:17Z run 52826874609 at the probe step
heartbeat: 2026-12-30T20:04:44Z run1 detector missed RichText subclasses (0 everywhere, invalid); run2 tmp/hl8552-run2 wip b543a464b
heartbeat: 2026-12-30T20:12:31Z run 52829684158 probe step
