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
heartbeat: 2026-12-17T19:35:04Z
- :sefariasqlite:jvmTest on fa5f5523: 1322 passed / 0 failed / 0 skipped (13 DeclaredBaseSeifNarrowingTest)
- patch.db verified: only upsert_link 3632 (all baseProvenance 0), 57 target books, 3435 target lines; other tables empty
- v43 release DB downloaded (sha a571e895... ok), decompressing to /home/user/qa/rel for spot-checks
running: /tmp/claude-0/-home-user-otzaria/a48f58a3-45e6-5050-b22e-df10b065ff96/scratchpad/seq.sh (DeclaredBase tests at a60cc294,178203a5,1b331476,58047717), then jvmTest on rebased scratch (82a05b19 + 5)
heartbeat: 2026-12-17T19:40:27Z
- rebased (82a05b19 + 5 cherry-picks, local only): :sefariasqlite:jvmTest 1334/0/0
- spot-check 20 random patch links on v43 release DB: all 20 same link row in v43, prov 2, base se'if != Seifim leaf, the leaf's se'if link stays 2. 3855 lines confirmed.
- finding: PR_BODY "118 in books without Seifim" — TSV gives 157 in the 5 untouched books (no Seifim in v43 release)
running: before-fix DeclaredBase tests (seq.sh)
next: write VERDICT.md, push prbody/lib7315r-qa
done: prbody/lib7315r-qa c4bf57787334d46cbb9bb4262fb7d45f0b241d12 (2026-12-17T19:44:08Z)
