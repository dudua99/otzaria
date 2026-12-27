claim: fix-lib8166c
started: 2026-12-27T06:12:53Z by worker 00-B
plan: finish prbody/lib8166-fix after prbody/lib8166-qa (SeforimLibrary patch, range headers, keep-commentary rule), result prbody/lib8166c-fix
instructions: FIX.md + QUEUE row lib8166c + prbody/lib8166-qa + notes/ms27.md lib8166
heartbeat: 2026-12-27T06:15:56Z
wip: wip/fix-lib8166c 60ef8f2
done so far:
- data downloaded (see wip README), QA harness reproduces 5,682 v44 COMMENTARY links demoted
next: design = after pre-scan, for Tanakh deps whose blank same-chapter rows would be demoted, read comment + verse text from the repository and ADD homes (range header, span between homes, DH found in demoted verse not home); measure on harness; Kotlin + tests
