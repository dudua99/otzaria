claim fix-7955
time: 2026-12-21T21:00:02Z
worker: 99-U9
instructions: FIX.md + notes/7955.md + notes/in/7955.md
doing: find-ref exact title ranking (דברים)
next: read notes, reproduce on upstream/dev
heartbeat: 2026-12-21T21:09:32Z
done so far:
- env: flutter 3.50.1, v44 DB at /tmp/w/lib/seforim.db (SeforimLibrary v44-20261218123905), probe = copy of test/find_ref/find_ref_toc_batch_real_db_benchmark_test.dart printing top rows
- REPRODUCED on dev a1ec75174: 'דברים' OK (book 5 first). 'דברים טו' (7 rows, דברים פרק טו missing!), 'דברים טו:' and 'דברים טו ב' -> 3484 'דברים טובים על קהלת' FIRST. 'טו' is prefix of 'טובים' -> startsWithMatch beats the book.
next: trace find_ref_repository.dart how startsWithMatch/location split; fix + failing test
heartbeat: 2026-12-21T21:19:22Z
- FIX committed: branch fix/find-ref-numeral-location-7955 @ 570cf47df (test 2f310a4f2 fails on base 1/3 pass, branch 3/3). _detectBooks demotes numeral-prefix hits (_numeralTailLocatesShorterName) + FindRefRankQuery.numeralsLocateNamedBook.
- real v44 probe 109 queries base vs fix: only דברים טו*, משלי י (fixed too), דברים נח, counts of שמות/ויקרא/במדבר/בראשית רב changed (tops same).
next: related suites -j1 branch+base (test/find_ref), analyze/format/ui_lint, merge-tree vs open PRs, BODY/VERDICT
done: prbody/7955-fix b6255e28d (branch fix/find-ref-numeral-location-7955 @ 570cf47df) 2026-12-21T21:28:21Z
