claim: find8617
time: 2026-12-31T13:26:54Z
worker: 00-C
plan: FIX.md + notes/dec31.md section find8617 (find-ref 'פרשת בשלח')
wip: wip/fix-find8617
next: reproduce on dev

update 2026-12-31T13:36:06Z: reproduced on dev aa70ad07f with real v44 (harness fv_harness_test.dart from wip/fix-8138c-data): 'פרשת בשלח' -> 4 wrong rows (העמק דבר, חק לישראל), 'בשלח' -> 22 rows (שמות בשלח first); 'רש"י פרשת בשלח' -> 0, 'רש"י בשלח' -> 1.
next: find how 'פרשת' is handled in lib/find_ref

update 2026-12-31T13:43:00Z: test a35c1cc6e on wip; index fix (implied 'פרשת' for root entries of key=Parasha structures, flat index + per-book cache) makes 'פרשת בשלח שני','פרשת בראשית' work but 'פרשת בשלח' still goes the multi-word path without global alt toc. next: _multiWordResults gating

update 2026-12-31T13:47:04Z: + rows carry 'parasha' flag to main-side rechecks; + global alt toc not blocked when only 'פרשת' detected books. 'פרשת בשלח' -> שמות בשלח first. next: full 54-parasha measurement, regression suites

update 2026-12-31T13:53:26Z: wip/fix-find8617 @ 5ddd59d91: bound key '\0פרשת X' (index + per-book + main rechecks) + query rewrite; 270-query measurement: 0 wrong new rows, top1 = Torah book, no lost rows below cap, same speed, same index build time. next: final branch fix/find-ref-parasha-8617 (2 commits), related tests branch vs base, analyze/format/ui_lint, merge-tree, prbody

update 2026-12-31T13:55:33Z: final branch fix/find-ref-parasha-8617 @ d9c6bf75a (test 9f9ca4a67 + fix). NOTE: by mistake wip/fix-find8617 was force-updated to d9c6bf75a; the earlier wip history is kept as wip/fix-find8617-hist @ 5ddd59d91. next: related tests branch vs base (test/find_ref test/data_providers test/utils/text), analyze/ui_lint, merge-tree, prbody

update 2026-12-31T14:00:04Z: branch fix/find-ref-parasha-8617 @ 4483a6545 (3 commits). merge-tree: 0 new conflicts with 70 open PRs (moved rewrite out of find_ref_db_isolate for #8510). running: flutter test -j 1 test/find_ref test/data_providers test/utils/text test/migration on branch (/home/user/otzaria) and base (/home/user/base). next: counts, quiet timing dev vs branch, prbody

update 2026-12-31T14:19:21Z: branch @ 1e5caaa00; suites branch 2648/10 skip/3 fail (root-perm env, same on base), base 2644/10/7 (4 = new test). next: quiet timing, prbody

done: prbody/find8617-fix b30f56f (branch fix/find-ref-parasha-8617 @ 1e5caaa00) 2026-12-31T14:21:53Z
