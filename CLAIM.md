claim: 2026-12-28T08:08:57Z
worker: 00-C
item: 8379 bug (find-ref BBM + daf in Rosh), following FIX.md + notes/new28.md section 8379
instructions: FIX.md + notes/new28.md section 8379
done so far:
- reproduced on v44 (release v44-20261218123905, seforim-schema7.db.zst.part-000/001) with the findref-verify harness (wip/fix-findref-verify:fv_harness_test.dart, FV_DB/FV_Q/FV_OUT env): "ראש בבא מציעא דף כה" -> 0, "ראש בבא מציעא כה" -> book 2044, "ראש בבמ"/"רא\"ש בב\"מ" -> 0, "בבמ דף כה" -> Gemara ok
- env: apt libgtk-3-dev needed for super_native_extensions rust build in flutter test
next: find why "דף" kills the Rosh book hit (find_ref_repository.dart ~2460/4583/4610), failing test, fix
heartbeat: 2026-12-28T08:28:57Z
- fix commit 796630d78 on wip/fix-8379 (test 852942037); real-lib compare: 28/3964 changed, all were empty before
next: test/find_ref suite branch vs base, analyze, ui_lint, merge-tree, shots, prbody
heartbeat: 2026-12-28T08:41:48Z
- tests: test/find_ref branch +1340 ~6, base +1335 ~6; 27 importer files 769/3/4 both (4 = root readonly env); analyze/format/ui_lint clean; merge-tree vs open PRs 8298 8306 8308 8364 clean
- branch fix/find-ref-rosh-daf-8379 @ 796630d78 pushed
next: real-app shots (SHOTS.md), then prbody/8379-fix
heartbeat: 2026-12-28T09:02:30Z (loop, shots build running: bash ~/shots/run.sh before|after)
done: prbody/8379-fix 955b5cf6f (READY; branch fix/find-ref-rosh-daf-8379 @ 796630d78; shots qa-shots/8379-real @ 730b43db2; wip/fix-8379 @ 7134b76bc has harness+logs)
