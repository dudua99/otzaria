claim: fix-8437r by worker 99-U1 (started 2026-12-29T14:02Z)
instructions: FIX.md + notes/8437r.md
wip: wip/fix-8437r d33f240c5 (8138c rebased on upstream/dev 26b643ca2 + test 535afe632 + fix d33f240c5)
done so far:
- v44 db (release v44-20261218123905 seforim-schema7.db.zst.part-000/001); harness fv_harness_test.dart (wip/fix-8138c-data) copied to test/; needs apt libgtk-3-dev
- root cause: _getRemainingTokens: query "ראש" eaten by tractate word "ראש" of "על ראש השנה" and "רה" eaten again as initials; and _planTocLookups blocked TOC for בית יוסף/ברית יעקב because section-rule initials (אוח/חומ) became tractate initials in 4865a7ce9
- fix: tractateWordMatched blocks initials strip; section-only initials block TOC only for hits titled "X על Y"
- tests: 5 new fail on 8138c head, pass with fix
running: full measurement 17,648 queries (8195 writer + 3601 QA + 5852 new names x sections) FV_TOP=50, dev (../base) and branch, outputs /tmp/w/m/{base,branch}.tsv (rerun: FV_DB=... FV_RULES=1 FV_TOP=50 FV_Q=q_all.txt FV_OUT=... flutter test test/fv_harness_test.dart)
next: timing run base5/branch5 (parallel), push data, prbody/8437r-fix. final branch fix/find-ref-tractate-initials-after-al-8138d @ 286166744 (pushed); BODY draft /tmp/w/out
heartbeat: 2026-12-29T15:12:44Z
done: prbody/8437r-fix d452eeb (branch fix/find-ref-tractate-initials-after-al-8138d @ 286166744, ff variant -8138d-ff @ 79b3683c3, data wip/fix-8437r-data c54086c)
