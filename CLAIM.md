claim: lib-lib16b
heartbeat: 2026-12-16T21:54:38Z
instructions: cloud-notes LIB_BUILD.md + notes/lib16b.md
result/wip: prbody/lib16b-seforim (append commits); build scripts in its build/ (dl.sh, run.sh, pipeline-v123.sh)
done so far:
- inputs downloaded = v43-20261212161059 provenance (build/dl.sh); trees: v1=beabce5f+workarounds, v2=+p6805v2+p6604g+p7556a (git am clean), v3=+fix-7556-general (clean)
- 7240 renumbered above SeforimAcronymizer #140 (Acronyms 61690/61691, BookAcronyms 64971/64972), patches in prbody/lib16b-seforim 7240/, checks pass
running: v2 full build since 19:08Z (log /home/user/work/log-v2-full.log; scripts/pipeline3.sh = build/pipeline-v1-v2.sh). v1 DONE 19:08Z (books/lines = v43). v3 NOT started yet (disk): after v2 -> cmpdb v1/v2, compress, producePatchAndVerify, delete v2 db, then run.sh v3 full
next: (in/sefaria-extract deleted for disk after v2's Sefaria phase: re-run scripts/dl-sefaria.sh before v3) wait v2; cmpdb v1/v2 + attrib; compress both; producePatchAndVerify v1->v2; delete v2 db; v3 seeded with v1/build/seforim.db.buildstate; DELTA/PR_BODY; OPTION_B_SECTION.md
takeover: rerun build/dl.sh + tree setup (PROGRESS.md) + pipeline from scratch (built DBs are lost)
