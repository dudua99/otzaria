claim: size-vectors
worker: 99-U1
started: 2026-12-24T07:29:20Z
instructions: WORKER.md + notes/round24.md + notes/btn.md + notes/size.md (section size-vectors)
plan: breakdown of the vector files, table of all ideas, measure candidates (bits, ids coding), quality/recall vs current 8-bit
wip: wip/fix-size-vectors (none yet)
done so far: -
next: read SeforimSemanticSearch docs
---
update: 2026-12-24T07:36:24Z
BLOCKER found: Otzaria/SeforimLibrary release LISTING is blocked here (github.com/.../releases* 403, api.github.com blocked); downloads by exact name work (seforim-schema7.db v44 downloaded OK), but the vector asset names carry an unknown 8-hex id (otzaria-vectors-<id8>-v44-...), so the real 2.6 GB keyed IVF cannot be fetched.
plan now: build-plan (SeforimSemanticSearch main 53fe822) on full v44 -> embed.jsonl; embed a uniform sample of windows across the whole library with model daas-p256-e4l8-v2 (onnx); FAISS 1.16.1 IVF SQ8 non-residual as the build does; measure lossless download transforms + lossy candidates (recall vs SQ8 exact); ship scripts so the coordinator reruns them on the full v44 keyed file.
work dir: /tmp/sv (scripts will be pushed to wip/fix-size-vectors)
next: cargo build -p build-plan, then run it on /tmp/sv/db/seforim.db
---
update: 2026-12-24T07:45:06Z
wip: wip/fix-size-vectors 2ebf34c (scripts + queries)
done so far: build-plan full v44 OK (12,104,852 texts, keys.olk 123,421,864 B = design doc); queries embedded (550); 40,350-window pilot embedding running (~40 min, /tmp/sv/emb40k.log)
next: run measure_vectors.py pilot (nlist 128) -> ideas table, BODY/VERDICT/QUESTION
heartbeat: 2026-12-24T07:56:54Z pilot embedding still running (/tmp/sv/emb40k.log); measure_vectors.py tested in both modes
heartbeat: 2026-12-24T08:14:04Z pilot embedding 12864/40350 at 08:04, ETA ~08:50
heartbeat: 2026-12-24T08:36:58Z pilot embedding restarted 08:23 (padding bug fixed: tokenizer.json has BatchLongest padding; engine uses none); 25664/40350 at 08:37
done: prbody/size-vectors-fix 5f65b6d (2026-12-24T08:55:08Z) NOT READY — needs local run on the full v44 keyed file
