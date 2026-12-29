claim: fix-8437s by worker U1 (started 2026-12-29T16:22Z)
instructions: FIX.md + prbody/8437r-qa VERDICT/BODY + notes/8437r.md; harness wip/fix-8437r-data fv_harness_test.dart (FV_DB=v44 FV_RULES=1 FV_TOP=50)
wip: wip/fix-8437s 0dd0e9fbce (on 286166744: tests + fix)
done so far:
- rule: tractate initials of ANOTHER tractate block the TOC search unless the word right before them is an exact book title in the library (מרדכי עירובין עז) or they come first (existing)
- 3 new tests (התוספות רי"ד ב"ק, התוספות ר"י הזקן ב"ק, רא"ש כתב יד ר"ה) fail on 286166744, all 18 pass
running: harness on v44 for q_mid (1296), q_mine (4698), q_all (17648) -> /root/fv/b5_*.tsv (re-run: FV_DB=/root/v44/seforim.db FV_RULES=1 FV_TOP=50 FV_Q=... FV_OUT=... flutter test test/fv_harness_test.dart)
heartbeat: 2026-12-29T16:33:52Z
next: compare with dev TSVs (wip/qa-8437r base8458/mid_base8458, wip/fix-8437r-data base.tsv.gz), new branch -8138e on upstream/dev, tests, BODY
heartbeat: 2026-12-29T16:48:55Z (loop)
done: prbody/8437s-fix cb7f58898 (branch fix/find-ref-tractate-initials-after-al-8138e @ 0dd0e9fbc, ff 64a83aff0)
