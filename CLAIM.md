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
heartbeat: 2026-12-27T06:05Z
- ROOT: _isTractateInitials/_namesTractate (fcc250d13, #8181) accept tractate initials only after 'על מסכת'/'על משנה'; titles 'X על בבא קמא' (Pobarsky 8154-8164, Maharam Chariff 8141-8150, no book_acronym rows) -> 'בק' stays as siman קב.
- wip/fix-8138b: test commit (find_ref_section_initials_after_al_test.dart, 4 fail on dev) + fix (BookAliasRules.sectionAbbreviation + _tractateNameAt in find_ref_repository.dart). Real v44: all Pobarsky/Maharam Chariff queries now right.
- running: wide comparison dev vs branch, /root/fv/qall.txt 8195 queries (findref-verify queries + QA q2 + QA 751 + new 3551 section-family set). harness: see heartbeat 1.
next: diff dev vs branch, then flutter test test/find_ref + importers on both, analyze, format, ui_lint, merge-tree, BODY/VERDICT
heartbeat: 2026-12-27T05:32:19Z
- first comparison: 259 better, 2 worse + ~70 others; found regression "מאירי שבת עז" (empty) -> _namesTractate now reads name after bare על too; rerunning /root/fv/fix2.tsv
heartbeat: 2026-12-27T05:42:51Z
- added guards: first-remaining-token, stripped (alias swallowed initials), no global AltToc when a book is named with tractate initials (יונה ע"ז). rerunning fix4.tsv
heartbeat: 2026-12-27T05:51:15Z
- comparison fix4: 268 better, 1 debatable (פרדס רימונים ע"ז עז: daf 77 not in AZ -> none), 37 neutral. suites running (/root/fv/t_*.log). CONFLICT with open PR #8298 (same lines) -> stacked variant in worktree ../on8298 (pr/8298 + fix, resolved)
done: prbody/8138b-fix 868218c32 (READY, DEPENDS ON #8298; branches fix/find-ref-tractate-initials-after-al-8138 @ b0cb0d7c0 and -on8298 @ d7c6a14dd) 2026-12-27T06:00:24Z
