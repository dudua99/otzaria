claim fix-7923
time: 2026-12-21T12:11:45Z
worker: 99-U9
instructions: FIX.md + notes/7923.md + notes/in/7923.md
next: read notes

update 2026-12-21T12:21:45Z:
wip: wip/fix-7923 (local final branch fix/group-import-errors-7923 4 commits)
- part1 grouped error (sidecar+importer) + tests; part2 UiSnack.showError multi-line stays until closed + test
- running suites core/user_content_import/settings/library branch vs base
next: shots? (error snack real app), prbody
wip moved: wip/fix-7923-2 3903952c6 (history rewritten locally before any final push; wip/fix-7923 obsolete)

update 2026-12-21T12:41:57Z:
wip: wip/fix-7923-2 f8e49134c
- ui_snack: no timer for list errors (fix of pending-timer in library_reload_loading_test)
- running focused suites branch vs base: /tmp/w/run5.sh
next: prbody (REAL SHOTS NEEDED if no time; harness ready in claim notes)

update 2026-12-21T13:07:05Z:
- focused suites: branch 1421/1/1 vs base 1417/1/1 (same root-perm failure)
- real shots BEFORE done (/tmp), AFTER running
next: qa-shots/7923-real, prbody/7923-fix

done: prbody/7923-fix 403a8527cff1b5bdc2b0b7421f48a0db89de7825 (branch fix/group-import-errors-7923 @ f8e49134c, shots qa-shots/7923-real 06558d64f) 2026-12-21T13:12:42Z
