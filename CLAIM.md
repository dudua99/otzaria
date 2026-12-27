claim: fix-8138b
time: 2026-12-27T05:12:59Z
worker: 00-B
what: fix #8138 second question (abbreviation after long name in find-ref) per notes/ms27.md section 8138b + FIX.md
instructions: FIX.md + notes/ms27.md#8138b
wip: wip/fix-8138b (none yet)
done so far: -
next: setup, reproduce
heartbeat: 2026-12-27T05:40Z
done so far:
- env: flutter 3.50.1 /root/flutter, v44 DB (SeforimLibrary v44-20261218123905 seforim-schema7.db.zst.part-000/001), harness = wip/fix-findref-verify fv_harness_test.dart + FV_RULES=1 (loads worker.getBookAcronymCache() into AcronymsCache incl. book_alias_rule)
- dev 5d32e38bf: RAE queries ('חידושי רבי עקיבא איגר ע"ז/ב"ק/ב"מ') ALREADY right; still wrong: 'שיעורי רבי דוד פוברסקי ב"ק/ב"מ/ע"ז/ב"ב' (→ other tractate siman/daf), 'פוברסקי ב"ק', 'מהר״ם חריף ב"ק', 'חידושי הלכות מהר״ם חריף ב"ב' (none). These books have NO book_acronym rows; 'X בבא קמא' works.
next: find why derived section alias (עז/בק) does not apply to these titles (lib/book_aliases/book_aliases.dart withCatalogBooks / ReferenceBooksCache)
