claim: fix-size-vectors4
worker: 99-U8
time: 2026-12-24T15:01:19Z
what: size-vectors4 — fewer bytes per vector at SQ8-level accuracy vs f32 (notes/size-vectors4.md)
instructions: notes/size-vectors4.md + notes/round24.md
wip: wip/fix-size-vectors4 (none yet)
done so far: -
next: read prbody/size-vectors-fix; get v44 IVF + model; pick ~100-150 lists
heartbeat: 2026-12-24T15:09:32Z
done so far (15:15Z): v44 keyed base downloaded+sha ok (ceb76334), seforim-schema7.db v44 + model daas-p256-e4l8-v2 downloaded; build-plan @53fe822 running. Base: non-residual SQ8 minmax, 4096 lists 366..11963.
finding: fp32 ONNX embeds only ~10-16 windows/s on this 4-core container -> 300-400k windows (spec) = 6-10 h; will embed a smaller set of whole lists and leave a full-size command for the coordinator's PC.
heartbeat: 2026-12-24T15:16:36Z
done so far (15:50Z): build-plan v44 -> keys.olk identical to the release. 3000 queries (1500 quotes, 900 tocText headings, 600 templated questions; seed 20261224) embedded. 30 most-probed lists selected = 95,810 windows (s/sel.npy).
FINDING: re-embedding windows with the published model (model.onnx sha 6eefb91b, tokenizer ad4573ad, '[PASSAGE] ', single-text runs, daas clean no-op) gives vectors whose cosine with the base's SQ8-decoded vectors of the same key is median 0.755 (p10 0.59, max 0.98); orthogonal Procrustes on 1100 pairs lifts held-out median only to 0.935. The base was built by 'seforim-gpu-worker 1.2' on ROCm. So the f32 truth here = CPU re-embedding (consistent space, real list membership), not the warehouse.
running: python3 -I s/emb.py model s/universe.jsonl s/universe.f32 512 "[PASSAGE] " 4 (~60 min, /tmp/w)
next: codec bound (score MSE vs SQ8) then recall for survivors.
correction: the '15:15Z'/'15:50Z' labels above were wrong; real UTC: universe embedding started 15:16Z.
heartbeat: 2026-12-24T15:29:33Z wip: wip/fix-size-vectors4 03f6eb7 (scripts + PROGRESS.md). Small dry run: pipeline works. Running: universe embedding (shard 12800/23953).
check: queries from my CPU pipeline find quoted windows equally well among the base's decoded SQ8 (0.847) and my f32 (0.840) for the same 1,597 windows -> compatible space, different vectors.
next: ev.py bound / encB / mixed / rabitq on the full universe, then recall for survivors + speed.
heartbeat: 2026-12-24T15:31:38Z (loop, embedding running)
heartbeat: 2026-12-24T15:46:40Z (loop, embedding running)
heartbeat: 2026-12-24T16:01:42Z (loop, embedding running)
heartbeat: 2026-12-24T16:05:11Z wip d6822f8: bound (SQ8 today=1.0; SQ8 resid+rand rot 0.19; best SQ6 2.40) and mixed widths (smart encoder, pca: 208 B 1.16x, 224 B 1.01x) saved. Running encB, rabitq; next mixedR then recall on test queries.
heartbeat: 2026-12-24T16:16:44Z (loop, embedding running)
heartbeat: 2026-12-24T16:25:32Z wip d56d6d6: recall done. No smaller code passes (mixed 232/240 pca: filtered r@10 -0.28 pt +-0.26); same size: random rotation + score-error encoder SQ8 +0.58 pt r@10 (CI 0.26). Running mixedPR (pca widths + inner random rotation); next: write prbody.
heartbeat: 2026-12-24T16:31:47Z (loop, embedding running)
done: prbody/size-vectors4-fix 3e88ab97301112019aa25f8b408efa3ad3456880 (2026-12-24T16:43:10Z) — SCOUT DONE / OWNER DECISION (224 B passes quality; scan x1.38-2.11; f32 = CPU re-embedding, warehouse confirmation needed)
