claim: fix-lib8138
time: 2026-12-24T04:54:47Z
worker: 99-U1 (session 01P7)
instructions: WORKER.md + notes/lib8138.md (+ prbody/8089a-fix as the model)
wip: none yet (work is data analysis; patches will go to prbody)
done so far:
- v44 DB (SeforimLibrary v44-20261218123905 seforim-schema7.db.zst part-000+001) has מרדכי על <tractate> ids 2155,6885,8676-8697; acronyms: 2155 has explicit 'מרדכי' (!), 6885 'מרדכי במ', others none
- SeforimAcronymizer master 761af5c (PR147 merged): section rule עבודה זרה->עז exists
- Flutter: palmoni5/flutter @2289e3eb (tag 3.50.1 locally), temp test = copy of test/find_ref/find_ref_toc_batch_real_db_benchmark_test.dart printing top-5 refs
next: run real find-ref on 'מרדכי עז' etc, find cause (likely explicit 'מרדכי' alias on BB)
heartbeat: 2026-12-24T05:02:02Z
done: prbody/lib8138-fix aee800475cc4711b704aca5a05fdaa081baeacf7 (2026-12-24T05:16:17Z)
