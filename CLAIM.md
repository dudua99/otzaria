claim: lib7050
time: 2026-12-31T06:02:13Z
worker: 00-A
instructions: FIX.md + notes/dec31.md section lib7050 + notes/7050h.md
plan: reproduce on latest dev with test of fix/library-hebrewbooks-second-phase-7050 @ 74216215b; port fix if still there, else find solving commit

takeover: 2026-12-31T07:36:22Z from d7391bd (no heartbeat 90+ min, no wip)
worker: 00-D

heartbeat: 2026-12-31T07:51:29Z
wip: wip/fix-lib7050 c45871965
instructions: FIX.md + notes/dec31.md section lib7050 + notes/7050h.md
done so far:
- dev aa70ad07f: old grid (library_browser.dart) deleted in 5acf9a271 (28.12 side-panel library). New tree keys rows by (parentPath, kind, category.path | identity of Book), list key const.
- widget test (test/library/view/library_hebrewbooks_second_phase_test.dart on wip) PASSES on dev: no loader, rows same position + same State; mutation (key by category identity) makes it FAIL -> test is sensitive.
- adding bloc test of real two-phase LoadLibrary (running)
next: finish bloc test, verdict NOT READY / ALREADY FIXED 5acf9a271 with proof

done: prbody/lib7050-fix cd3b5968d (NOT READY, ALREADY FIXED 5acf9a271; tests branch test/library-hebrewbooks-second-phase-7050b @ e45e8051b)
