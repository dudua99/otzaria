claim: fix-en0101b
worker: 00-B
time: 2027-01-01T18:23:11Z
will: en0101b per notes/jan01.md: rows of prbody/en0101-fix TABLE.tsv that belong to our PRs -> settingsText + settings_en.arb, regenerate, l10n tests, shots; branch fix/english-texts-0101
instructions: WORKER.md + FIX.md + notes/jan01.md sections en0101b, en0101, 18:25Z

progress 2027-01-01T18:32:28Z:
wip: wip/fix-en0101b b8382417e (on dev 8bd2d6a126)
done so far:
- commit 1 test/settings/l10n/english_texts_0101_test.dart fails on dev (catalog misses 11 keys)
- commit 2 fix: 11 keys (12 rows of TABLE.tsv) via settingsText + arb + regenerated catalog; l10n tests 157 pass
- excluded: context_menu_utils 'פתח ועבור לכרטיסייה' (#5564 only fixed spelling, whole menu untranslated), 2x file name 'ייצוא הערות אוצריא' (data)
next: related tests branch vs base; Linux build env (/work/out/setup.sh) for real app English check + shots of 2 screens

progress 2027-01-01T18:40:52Z:
branch fix/english-texts-0101 @ ad192263e (pushed; test + fix, advanced_search_controls dropped: conflicts with open PR #8600; guard test of #8022 skips the generated catalog)
related tests (96 files) branch: +1248 -1 (guard, fixed: rerun 178 pass); base run in /work/base -> /work/out/rel_base.log
real app: /work/app (detached dev) + integration_test/en0101b_shots_test.dart (copy in /work/out), run: bash /work/out/run.sh before|after
next: BEFORE run (building), then checkout fix branch in /work/app, AFTER run, qa-shots/en0101b-real, prbody/en0101b-fix

done: prbody/en0101b-fix 7cd669542 (branch fix/english-texts-0101 @ ad192263e, shots qa-shots/en0101b-real @ bf9c7c474) 2027-01-01T19:00:37Z
