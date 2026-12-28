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
