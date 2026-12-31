claim: 2026-12-31T10:06:43Z
worker: 00-B
what: qa-flaky31: independent QA per QA.md of prbody/flaky31-fix (test/flaky-3112 @ 15f5714f5)
instructions: QA.md + notes/dec31.md section flaky31; branch test/flaky-3112 @ 15f5714f5
done so far: 2026-12-31T10:13:13Z commit 1 fails on dev (10.0017s), passes on branch; /proc/self/fd probe with a 3s injected slow write: dev holds logs/errors.txt open at tearDownAll, branch none
next: running sweep of 259 test files with temp data root for stuck background log drains (local hook in flutter_test_config, JSON reporter), then related tests branch vs dev, analyze/format, merge-tree, prbody/flaky31-qa
heartbeat: 2026-12-31T10:28:16Z (loop)
done: prbody/flaky31-qa 3b8bc7fa44be15fa874372cf4f2992614bce9023 (2026-12-31T10:34:33Z) READY, no commits needed
