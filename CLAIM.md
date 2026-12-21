claim fix-7861b
time: 2026-12-21T11:32:47Z
worker: 99-U9
what: 7861b option ב (hide headings+empty lines of sections without text in shown edition)
instructions: FIX.md + notes/7861b.md + notes/7861.md
next: read notes, code

update 2026-12-21T11:38:11Z:
wip: wip/fix-7861b 5a7c9c135
done so far:
- provider _loadEditionHiddenLinesInIsolate + editionHiddenLines(); tests test/data_providers/edition_hidden_lines_test.dart pass; real v41 DB: Blau hides 11-31, Vol2 hides 2-10
next: repository+bloc state field editionHiddenLines, TOC filter, combined view SizedBox.shrink for hidden items, widget test, real shots

update 2026-12-21T11:42:34Z:
wip: wip/fix-7861b bbf9b531e (4 commits)
- widget test combined_view_edition_hidden_lines_test fails w/o view change, passes with
- running related suites (/tmp only) then real shots (BEFORE dev, AFTER bbf9b531e) with harness shots_7861b_test
next: prbody/7861b-fix

done: prbody/7861b-fix 245fd733b60d2c88be0a04ee7e39192a83c9c473 (branch fix/edition-hide-empty-sections-7861 @ 4d4cc5f0f, shots qa-shots/7861b-real df07a4aa8) 2026-12-21T12:11:27Z
