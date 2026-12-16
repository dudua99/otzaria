claim: lib-lib16b
heartbeat: 2026-12-16T18:03:35Z
instructions: cloud-notes LIB_BUILD.md + notes/lib16b.md
result/wip: prbody/lib16b-seforim (append commits); build scripts in its build/ (dl.sh, run.sh, pipeline-v123.sh)
done so far:
- inputs downloaded = v43-20261212161059 provenance (build/dl.sh); trees: v1=beabce5f+workarounds, v2=+p6805v2+p6604g+p7556a (git am clean), v3=+fix-7556-general (clean)
- 7240 renumbered above SeforimAcronymizer #140 (Acronyms 61690/61691, BookAcronyms 64971/64972), patches in prbody/lib16b-seforim 7240/, checks pass
running: v1 full build since 15:30Z (log /home/user/work/log-v1-full.log, Sefaria phase); pipeline2.sh (serial: then v2 full, then v3 full, seeded with v1 final buildstate; disk allowance too small for concurrent)
next: wait builds; compressLineContent; producePatchAndVerify v1->v2, v1->v3; full SQL comparison; DELTA/PR_BODY per change; OPTION_B_SECTION.md
takeover: rerun build/dl.sh + tree setup (PROGRESS.md) + pipeline from scratch (built DBs are lost)
