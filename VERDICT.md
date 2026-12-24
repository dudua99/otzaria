SCOUT DONE
OWNER DECISION: a smaller code with the same accuracy exists — 224 B/vector (8 bit × 128 + 6 bit × 128 dimensions after a PCA-ordered rotation, codes chosen on the build machine for the smallest score error) is ≥ today's SQ8 on recall@10/50/80, worst 1%, every query kind and the filtered search (1,000 unseen queries), and saves 370 MB of disk (−12.5%) and ~260–315 MB of download; but its scan is 1.38× (AVX-512) / 2.11× (AVX2) / 1.29× (no SIMD) of SQ8's (+~2% of the whole smart-search action), it needs a two-part layout that no FAISS IVF type has (new scan code in SeforimSemanticSearch) and a full re-download. Free alternative at the same size: FAISS's own --rotate + the same encoder = +0.58 pt recall@10 (±0.26) with no device change.

Unit: size-vectors4 (worker 99-U8, 24.12). No branch in a code repository, no PR, no comments. Scripts + raw results here; WIP history wip/fix-size-vectors4.

Read BODY.md section "מגבלות" before acting: the f32 "truth" is a CPU re-embedding of the windows with the published model, and the base's own codes are NOT reproducible from it (median cosine 0.755 per key) — the build machine's warehouse f32 should confirm the numbers (one command, BODY.md "לשחזור").
Local visual check: not relevant (no UI).
