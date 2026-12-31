claim: find8617
time: 2026-12-31T13:26:54Z
worker: 00-C
plan: FIX.md + notes/dec31.md section find8617 (find-ref 'פרשת בשלח')
wip: wip/fix-find8617
next: reproduce on dev

update 2026-12-31T13:36:06Z: reproduced on dev aa70ad07f with real v44 (harness fv_harness_test.dart from wip/fix-8138c-data): 'פרשת בשלח' -> 4 wrong rows (העמק דבר, חק לישראל), 'בשלח' -> 22 rows (שמות בשלח first); 'רש"י פרשת בשלח' -> 0, 'רש"י בשלח' -> 1.
next: find how 'פרשת' is handled in lib/find_ref
