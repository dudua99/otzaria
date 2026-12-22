claim: fix-7849
time: 2026-12-22T09:14:49Z
worker: 99-U9
what: FIX.md flow for #7849 (find-ref "ראש נדה ט ו" misses פסקי הרא"ש) — real find-ref on library v44
instructions: FIX.md + notes/7849.md + notes/in/7849.md
wip: wip/7849 (not yet)
done so far: library v44 seforim.db at /root/lib44 (sha verified)
next: inspect DB (book + alias tables), run real FindRefRepository against v44
heartbeat: 2026-12-22T09:16:14Z
done so far: real find-ref probe (test/find_ref/zz_probe_7849_real_db_test.dart, harness of find_ref_toc_batch_real_db_benchmark_test, OTZARIA_BENCH_DB=v44) on dev f4a5074dc: 'ראש נדה ט ו' -> #0/#1 תוספות הרא"ש נדה דף ט./ט:, #2 פסקי הרא"ש על נדה פרק ט הלכה ו. book_acronym v44: 'ראש','ראש נדה','ראש על נדה','רש','רש נדה' on 2154 (Tosafot HaRosh Nidda); 2052 Piskei only 'פסקי הרא"ש נידה','פסקי רא"ש נידה'.
next: find alias source (SeforimAcronymizer) and decide app ranking vs data patch
wip: wip/7849 3045c2ac3 (probe only)
done: prbody/7849-fix 8494d060a7ab0ade989cb62d85eb1d2c19d8a721 (LIBRARY-PATCH SeforimAcronymizer, owner OK needed)
time: 2026-12-22T09:18:48Z
