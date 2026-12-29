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

update: 2026-12-29T05:32:19Z
wip: wip/fix-8305b f3c9ec2ae (test 2dcdd50e0 + fix f3c9ec2ae)
done so far:
- fix done, related suites (99 files) branch +2256 ~6 -1 vs dev +2252 ~6 -1 (same pre-existing root-chmod failure in plugin_bridge_adapter_test)
- analyze/format/ui_lint clean; merge-tree vs 54 open PRs: no new conflict
next: real-app shots per notes/linuxshots/SHOTS.md, harness adapted from prbody/8278-shots:shots_8278_test.dart (book with explicit 'כותרות' column). Then prbody/8305b-fix.
running: env setup (apt, WPE SDK, library v41) in background
heartbeat: 2026-12-29T05:47:21Z (loop)

done: prbody/8305b-fix 99713eb23 (2026-12-29T05:50:52Z); branch fix/explicit-default-structure-name-8305b @ f3c9ec2ae; shots qa-shots/8305b-real @ 91e074d5e
