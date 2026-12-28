claim: qa-8372
claimed: 2026-12-28T08:45:53Z
worker: 00-W4
instructions: QA.md + notes/new28.md section 8372; fix result prbody/8372-fix
progress 2026-12-28T08:49:40Z: fail-on-dev ok (5 fail dev / 211 pass branch); reviewing diff; next: suites branch vs base, merge-tree, Y-PLONI checklist
progress 2026-12-28T08:52:09Z: analyze/format/ui_lint clean; merge-tree: only #8156 new conflict (tried isolating name at select -> conflicts with #8156+#8306, dropped, not pushed). suites running /tmp/qa_{branch,base}.log
next: counts, rerun test/navigation on 77f8a77fc, write prbody/8372-qa
heartbeat 2026-12-28T09:01:20Z: suites at ~2200 tests
heartbeat 2026-12-28T09:11:21Z: suites at ~3900
heartbeat 2026-12-28T09:19:24Z: big suites done (branch 4493/4/3, base 4486/4/3 same fails); re-running test/navigation on 77f8a77fc
done: prbody/8372-qa 3883c73 (READY, branch unchanged @77f8a77fc)
at: 2026-12-28T09:21:31Z
