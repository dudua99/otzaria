claim/lib-lib7315r-qa
started: 2026-12-17T19:24:50Z
instructions: LIB_BUILD.md + notes/lib7315r-qa.md (cloud-notes)
done so far:
- claimed
next: read prbody/lib7315r, fetch SeforimLibrary fix/declared-base-per-section-7315r2 fa5f5523, check upstream otzaria head, run :sefariasqlite:jvmTest
heartbeat: 2026-12-17T19:26:28Z
done so far:
- upstream otzaria now 82a05b19 (14 commits past 616a2ab9: #231 #233 #234 #235; no overlap with the 3 files); fa5f5523 cherry-picks cleanly (local scratch, not pushed)
- code review of DeclaredBaseSeifNarrowing.kt in progress
running: :sefariasqlite:jvmTest on fa5f5523 worktree (JDK temurin 25.0.1 from github, local android-removal workaround = prbody/lib7315r local_workarounds.diff, init script removing dl.google.com repos)
next: test counts, before-fix failures of a60cc294/1b331476, delta spot-check, PR_BODY check, VERDICT
