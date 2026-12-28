claim: fix-8378
claimed: 2026-12-28T08:12:55Z
worker: 00-W4
instructions: FIX.md + notes/new28.md section 8378
wip: (none yet)
instructions: FIX.md + notes/new28.md section 8378
done so far:
- downloading v44 seforim.db (tag v44-20261218123905) to count heading spellings of thousands
next: count headings like 'סימן א כה' / 'סימן אלף' per book in v44; read lib/find_ref + lib/utils/text/find_ref_text_matching.dart
progress 2026-12-28T08:17:34Z:
- v44 facts: Radbaz 1025 = 'תשובה תתרכה' (part ג, book 5783); parts ד-ו use 'תשובה א רא'; 32 books use 'סימן אלף X' (1555 headings).
- dev: 'שו"ת הרדב"ז סימן אלף כה' => 0 results; 'סימן תתרכה' => 1 (correct).
- probe test: test/find_ref/zz_probe_8378_test.dart (copy of toc_batch_real_db_benchmark with PROBE_QUERIES env), DB ~/lib44/seforim.db
next: thousands variant in seforim_repository getTocEntriesForReference beside _tocSpellingVariants
progress 2026-12-28T08:29:30Z:
- wip: wip/fix-8378b 0de2168c2 (test b28749e0b fails 3/4 on dev; fix 0de2168c2 passes 4/4)
- v44 probe: 212 queries base vs branch: only 2 intended changes (Radbaz אלף כה / אלף תקעא)
- running: flutter test -j 1 test/find_ref test/utils test/migration test/data_providers test/data on branch and base worktree; logs /tmp/suite_{branch,base}.log
next: compare counts, ui_lint, merge-tree vs open PRs, write prbody/8378-fix
heartbeat 2026-12-28T08:41:00Z: suites still running (branch +4461 -3, base +4601 -3)
done: prbody/8378-fix eeddfc9 (READY, branch fix/find-ref-thousands-8378 @ 0de2168c2)
at: 2026-12-28T08:45:14Z
