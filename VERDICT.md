NOT READY
NEEDS LOCAL RUN: the full v44 keyed IVF base cannot be fetched from the cloud (Otzaria/SeforimLibrary release pages and api.github.com are blocked; a download works only by exact asset name, and the vector assets carry an unknown <id8>). Run once on the coordinator's PC, on the real files: `python3 -I scripts/measure_vectors.py --index <v44 keyed base>.ivf.faiss --keys keys.olk --queries queries.f32 --near-dup --out result-full.json` (queries.f32: `python3 -I scripts/embed.py <model dir> queries.jsonl queries.f32 128 "[QUERY] " 4`).

Unit: size-vectors (worker 99-U1, 24.12). No branch in a code repository: nothing passes without a decision (see below). No PR, no comments.

## Result in one line
No smaller CODE keeps the quality: every lossy option (SQ6, SQ4, RaBitQ 4–7 bits, PQ, PCA 192/224) loses 2–12 points of recall@10 against an exact search over today's SQ8 vectors, while SQ8 itself is 0.991 against f32. What is left is lossless and download-only: about 3% from coding each list's codes against its median (A2) and about 2.7% from sending the ids as key-file ordinals (I1) — together roughly 140 MB of the 2.6 GB base, if the full file behaves like the pilot. Both need a new download format in two repositories (SeforimLibrary pack + SeforimSemanticSearch crates/api unpack) → maintainers' decision (QUESTION.md).

## How it was measured (pilot, full library sampled — NOT final numbers)
- `seforim-schema7.db` v44 (release v44-20261218123905, parts SHA-256 checked) → `tools/build-plan` of SeforimSemanticSearch @53fe822 on the whole library: 12,104,852 texts to embed, key file 123,421,864 B (= the design doc's v44 numbers).
- A uniform sample of the whole library: every 300th window of embed.jsonl → 40,350 windows; embedded with model-daas-p256-e4l8-v2 (ONNX, `[PASSAGE] `, no padding, ≤512 tokens). Sanity: a 5–10-word quotation finds its source window in the top 10 for 70% of 300 quotations.
- 550 queries: 300 quotations of sampled windows + 250 headings from tocText (queries.jsonl, seed 20261224), `[QUERY] `, ≤128 tokens.
- FAISS 1.16.1 (the version build_ivf.py requires), index as the keyed build: IndexIVFScalarQuantizer QT_8bit, non-residual, inner product; nlist 128 for 40k points (~315 a list; production 4096 lists of ~2,800).
- Recall = overlap of the top 10 / top 50 with exact search over the SQ8-decoded vectors (the spec's reference), and against f32.

## Part B — lossy (all need R4 changed; none passes)
| code | bytes/vector | disk vs SQ8 | r@10 / r@50 vs SQ8-exact (all lists) | r@10 vs f32 | ms/query 1 thread (40k, all lists) | verdict |
|---|---|---|---|---|---|---|
| SQ8 (today) | 256 | – | 1.0000 / 1.0000 | 0.9913 | 0.548 | reference |
| RaBitQ 7 bit | 244 | −4.7% | 0.9820 / 0.9695 | 0.9858 | 0.731 | fails (−1.8 pt, small gain) |
| RaBitQ 6 bit | 212 | −17% | 0.9735 / 0.9633 | 0.9742 | 0.683 | fails |
| SQ6 | 192 | −25% | 0.9644 / 0.9736 | 0.9662 | 1.148 | fails, and 2× slower to scan |
| rotation (uncentered PCA) + SQ6 | 192 | −25% | 0.9633 / 0.9721 | 0.9645 | 1.138 | fails |
| PCA 192 dims + SQ8 | 192 | −25% | 0.9424 / 0.9564 | 0.9447 | 0.438 | fails |
| PCA 224 dims + SQ6 | 168 | −34% | 0.9518 / 0.9641 | 0.9536 | 1.015 | fails |
| RaBitQ 5 bit | 180 | −30% | 0.9484 / 0.9466 | 0.9500 | 0.647 | fails |
| PQ128 | 128 | −50% | 0.9195 / 0.9398 | 0.9195 | 1.721 | fails |
| SQ4 | 128 | −50% | 0.8773 / 0.9032 | 0.8771 | 1.442 | fails (repo doc: 0.815 on the real library) |
| RaBitQ 4 bit | 148 | −42% | 0.8816 / 0.8906 | 0.8809 | 0.617 | fails |
| PQ64 | 64 | −75% | 0.7729 / 0.8048 | 0.7745 | 0.724 | fails |
Same at nprobe 8/128: SQ8 0.9095, SQ6 0.8845, RaBitQ7 0.8964 (result-pilot.json). Two-layer (4-bit pass + rescoring from a second layer) is bigger than SQ8 in total, because the device has no f32/int8 vectors to rescore from (R12, S3).

## Part A — lossless, download only (installed index byte-identical, same SHA-256)
Pilot index 10,786,728 B (codes 10,329,600, ids 322,800, rest 134,328):
| variant | bytes | vs published (zstd -10) |
|---|---|---|
| A0 zstd -10 (build_library_vectors.sh today) | 9,682,179 | – |
| A0 zstd -19 / -19 --long=27 | 9,690,878 / 9,690,386 | +0.1% (no gain) |
| A1 codes transposed per list + ids apart, zstd -10 | 9,640,128 | −0.4% |
| A4 minus the SQ8 code of the list centroid (no side data) | 9,556,995 | −1.3% |
| **A2 minus each list's per-dimension median (+1 MB medians), zstd -10** | 9,409,833 | **−2.8%** |
| A3 minus the previous code of the list | 9,938,201 | +2.6% (worse) |
| order-0 entropy of A2 per (list, dimension) — bound for an arithmetic coder | 8,325,332 + 457,128 | −9.3% (bound, small lists flatter it) |
| **I1 ids as key-file ordinals, delta per list, varint + zstd** | ids 322,800 → 90,733 | **−72% of the ids** |
Full library, from the real key file (no vectors needed): 12,104,852 keys; ids today ≈ 8 B × ~11.57M codes ≈ 92.6 MB, as ordinals ≈ 24 MB even with lists drawn at random (conservative) → ≈ −69 MB per base.
Device cost of undoing A2: one byte addition per code byte: 0.3 s for 4096 lists × 2,800 × 256 here (numpy), ~1 s on `weak`; no extra disk (streamed with the zstd decode). I1: the device already holds keys.olk and checks every id against it.

## Not measurable from a sample (the full run gives it)
- near-duplicate codes (cos ≥ 0.995 / 0.99 / 0.98): 0 / 0 / 12 of 40,350 in the pilot, but a 1-in-300 sample hides neighbours; the v31 study in ARTIFACT_CONTRACT says sharing short lines' vectors at 0.99 would remove 6.2% of slots (a recipe/alias_threshold change, quality changes → decision).
- A2/H on real lists of ~2,800 codes with 4096 tighter clusters: likely better than the pilot's 315-code lists.

## All ideas (one table)
| idea | disk saved | download saved | speed weak/normal | quality | patches | who changes | one-time price | risk |
|---|---|---|---|---|---|---|---|---|
| A2 per-list median residual for the download | 0 | ~3% ≈ 75 MB (pilot) | install +~1 s; search same | identical | same on delta IVF | SeforimLibrary artifact_io.py + SeforimSemanticSearch crates/api release_assets | none now (keyed not released yet) | low; custom codec code |
| I1 ids as key-file ordinals | 0 | ≈ 69 MB | install +s | identical | delta: ~ids of new codes | same two + key file reader | none now | medium (ids rebuilt from keys.olk) |
| zstd -19 / --long | 0 | 0 | – | – | – | – | – | rejected (+0.1%) |
| arithmetic coder per (list, dim) | 0 | up to ~9% (bound) | install slower | identical | same | both | none now | R1 ("no from-scratch components") → rejected |
| SQ6 / RaBitQ / PQ / SQ4 / PCA | 5–75% | same % | SQ6 scan 2× slower | −2 to −23 pt r@10 | smaller | both + R4 | full re-download if after release | fails gate |
| wider alias sharing (near-equal vectors) | ~6% at 0.99 (v31 study) | ~6% | same | lines share approximate vectors | smaller | SeforimLibrary recipe threshold | full re-download after release | decision |
| fewer dimensions | – | – | – | PCA192 −5.8 pt | – | model | – | rejected |
| convert the existing 8-bit base without new embeddings | A-options need none (same bytes); lossy ones are rebuilt from the warehouse f32 on the build machine | | | | | | | |
