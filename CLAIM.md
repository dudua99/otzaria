claim: qa-speed38
time: 2026-12-31T22:47:46Z
worker: 00-E
what: independent QA of prbody/speed38-fix, branch perf/findref-3112 @ 6cb4753ef, per QA.md + notes/dec31.md speed38
instructions: QA.md + notes/dec31.md section speed38 + notes/round29.md perf29
done so far: -
next: setup flutter, read diff
heartbeat: 2026-12-31T23:03:52Z
done so far: flutter 3.50.1 at /home/user/flutter; libgtk-3-dev needed (apt) for super_native_extensions native build; worktree ../base = upstream/dev 0cb9cc1b4; diff read (lib/find_ref/view/find_ref_panel.dart _QueryMatchListenable)
next: new tests on dev lib (should fail), related tests find_ref branch vs dev -j 1, analyze/format/ui_lint, merge-tree vs dev + open PRs touching find_ref_panel.dart, break attempts
