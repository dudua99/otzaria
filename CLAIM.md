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
