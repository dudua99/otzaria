claim: qa-7849
time: 2026-12-22T09:58:30Z
worker: 99-U8
instructions: QA.md + notes/libq-2212.md (lib7849 independent QA of prbody/7849-fix)
wip: -
done so far: -
next: read patches, fetch SeforimAcronymizer master, check data
heartbeat: 2026-12-22T10:00:35Z
done so far:
- patches 0001/0002 apply on SeforimAcronymizer master d52f5e5 (unchanged); build-db + validate-db (vs master) passed; export-canonical round-trip byte-identical
- check-alias-ownership: master 2 failures (lines 55,56), patched 0 of 57; test_alias_rules OK; DCO sign-off on both commits (repo has dco.yaml CI)
- 'ראש' bare stays on 8 other books, 'רש' on 4 others; 'רא"ש על נדה' normalizes equal to 'ראש על נדה' (redundant but matches other tractates)
running: download v44 seforim-schema7.db.zst parts + flutter 3.50.1 to /opt, for independent real find-ref run (probe wip/7849 3045c2ac3)
next: run probe on dev with v44 before/after applying patch rows to book_acronym copy
done: prbody/7849-qa 9a217ba3710aa25f5b8b6eccfd99f3139e995b2e (2026-12-22T10:08:55Z)
