claim: fix-7850
time: 2026-12-22T09:19:06Z
worker: 99-U9
what: #7850 חוות דעת SA se'if markers not linked — real DB check (v44) + app rule or library patch
instructions: FIX.md + notes/7850.md + notes/in/7850.md
wip: wip/7850 (not yet)
done so far: library v44 seforim.db local (book_acronym of 2052/2154 modified locally for 7849 — irrelevant here)
next: inspect חוות דעת lines with markers and their links vs a working SA commentary
heartbeat: 2026-12-22T09:19:39Z
done so far: v44: links SA YD(383)->חוות דעת חדושים(5966) COMMENTARY prov0 x1181, ->ביאורים(7919) prov0 x697; book_base_text declares 383 for both; all other YD commentaries prov2. App rule section_source_links.dart needs prov2.
next: find provenance assignment in SeforimLibrary generator; prepare patch
heartbeat: 2026-12-22T09:22:34Z
done so far: root cause = SeforimLibrary: ForDB book_base_texts.csv (#225, BookBaseTexts.kt applyBookBaseTexts) writes book_base_text only; Otzaria links keep baseProvenance 0 (lib7315r PR_BODY line 55 noted it). Patch in /root/sl branch fix/fordb-declared-base-provenance-7850 (test commit + fix in BookBaseTexts.kt markDeclaredBaseLinks). 
next: run ./gradlew :sefariasqlite:jvmTest --tests '*BookBaseTextsTest*' on test commit (fail) and fix (pass); then app-path check on local v44 with UPDATE
heartbeat: 2026-12-22T09:30:51Z
done so far: SL patch b57e50e test (fails before: BookBaseTextsTest 6 tests 1 failed) + 8189ea5 fix (5 related classes 44/44 pass). App-path (probe from prbody/lib7315 probe_7315_all_test.dart, PROBE_BOOKS=5966,7919,3870) on v44: before 0 declared lines in 5966/7919; after local UPDATE prov=2: 1181/1181, 697/697 resolved, 3870 control unchanged (2534 declared, 2488 resolved).
running: full :sefariasqlite:jvmTest (log /tmp/sl_full.log), local build workarounds = prbody/lib7315r local_workarounds.diff + androidx Stable stub
next: write prbody/7850-fix with patches
wip: wip/7850 6a1c1e987 (probe only)
done: prbody/7850-fix dcc4dfabdd71bf0c9067f649f9a440ebae0a585f (LIBRARY-PATCH SeforimLibrary, owner OK needed)
time: 2026-12-22T09:35:39Z
