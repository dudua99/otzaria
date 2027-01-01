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
