claim: lib-lib16b
heartbeat: 2026-12-16T23:34:40Z
instructions: cloud-notes LIB_BUILD.md + notes/lib16b.md
result/wip: prbody/lib16b-seforim (append commits); build scripts in its build/ (dl.sh, run.sh, pipeline-v123.sh)
done so far:
- inputs downloaded = v43-20261212161059 provenance (build/dl.sh); trees: v1=beabce5f+workarounds, v2=+p6805v2+p6604g+p7556a (git am clean), v3=+fix-7556-general (clean)
- 7240 renumbered above SeforimAcronymizer #140 (Acronyms 61690/61691, BookAcronyms 64971/64972), patches in prbody/lib16b-seforim 7240/, checks pass
running: v3 full since 23:24Z (restart) (scripts/pipeline4.sh = build/pipeline4.sh, log /home/user/work/log-v3-full.log). DONE: v1, v2, cmp v1/v2, compress, patch v1->v2 verified (all in prbody delta/)
next: after v3: compress v3; cmpdb v1(compressed) vs v3 (decode zstd frames where bytes differ); per-book 48 table; producePatchAndVerify v1->v3; OPTION_B_SECTION.md; fill PR_BODY BUILD sections; VERDICT.md
takeover: rerun build/dl.sh + tree setup (PROGRESS.md) + pipeline from scratch (built DBs are lost)
