claim: fix-8305b
time: 2026-12-29T05:05:27Z
worker: 00-W1
plan: follow-up of merged #8305 (explicit structure named like the default heading structure is hidden). FIX.md + notes/new29.md section 8305b.
instructions: FIX.md + notes/new29.md (8305b)
wip: wip/fix-8305b (not yet)
next: read #8305 / #8278, find UserImportParser.defaultHeadingStructure, failing test

update: 2026-12-29T05:11:04Z
wip: wip/fix-8305b 2dcdd50e0 (failing tests: alt_toc_sidebar_unnamed_user_structure_test "מבנה יחיד ששמו כותרות", user_headings_import_test "שם כותרות שנכתב")
done so far:
- reproduced on dev 2f553ff46: explicit 'כותרות' stored with key 'כותרות' = same as default -> hidden
next: fix in import: default (no name typed) keeps key 'כותרות' (old dbs keep #8305 look); explicit 'כותרות' -> key 'Headings' via kHebrewAltTocStructureKeys; ParsedHeading.structureNamed; replaceBookHeadings deletes same heTitle keys
