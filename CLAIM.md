claim: 2026-12-23T11:44:13Z worker 99-U8
item: 8068q — measure find-ref personal-prefix fix on real DB v44
instructions: FIX.md + notes/8068q.md
wip: wip/fix-8068q
next: setup flutter, DB v44, measurement test
progress 2026-12-23T11:52:24Z: flutter 3.50.1 + DB v44 (seforim-schema7 from SeforimLibrary v44-20261218123905) ready; temp harness test/find_ref/meas_8068q_test.dart (factory wiring + injected personal books/TOC, sets none/a/b/c/d, 366 queries era x masechet/SA/words, both orders, 3 runs). Compare devwt=5d9aabf7e vs m8068 = dev + branch lib diff.
next: run harness both trees, compare with python
progress 2026-12-23T12:11:22Z: real-DB v44 measured (0 era results lost, 0 order changes; one flood: "ראשונים ראש השנה" 17 unrelated personal before era). Fix pushed: fix/find-ref-personal-title-prefix-7973q @ b5682697f (test 4c85bfa1b fails on 5b347a24d). wip/fix-8068q is outdated (history rebuilt) — use the fix branch. Raw results /root/meas only (local).
next: re-measure with fix on real DB; test/find_ref suite branch vs 5b347a24d; prbody
done: prbody/8068q-fix b45ec329b (fix branch fix/find-ref-personal-title-prefix-7973q @ b5682697f) 2026-12-23T12:30:24Z
