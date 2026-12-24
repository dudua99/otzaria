# size-vectors4 — fewer bytes a vector with the SAME accuracy as today (24.12, owner asked for more methods)

Read prbody/size-vectors-fix (VERDICT, scripts) and SeforimSemanticSearch crates/engine/tools/ivf/README.md + docs/REQUIREMENTS.md first.
Two things were wrong in the first round: (1) every code was compared with TODAY'S CODES, not with the full f32 vectors — an equally accurate code can never score 1.0 there;
(2) only the plain settings were tried: min/max ranges (one outlier stretches a dimension's range), not residual, the same number of bits for every dimension, plain rounding.
**The bar:** recall against the exact f32 search must be ≥ SQ8's own (0.991 @10 in the pilot), and so must @50/@80, the worst 1% of queries, the labelled queries and gates of the project
(QUALITY_RESULTS.json, full_library_gates.json, validation.json) and filtered searches. Paired per query, with a confidence interval. Lower by more than the noise = rejected. Quality first.
**Data with the real density** (a 1:300 sample hides neighbours): take the published v44 IVF; choose ~100-150 whole lists that the test queries probe most, embed all their windows
again (f32; 300-400k), and evaluate queries inside these lists. ≥ 2,000 queries: headings, quotations, short questions; keep a third unseen for the final numbers.
Candidates, cheapest for the maintainers first (R1: FAISS built-in features only):
A. FAISS as is: QT_6bit (and other widths / TurboQuant or tqmse types if 1.16.1 has them) × rangestat {quantiles 0.001/0.005/0.01, meanstd 3-4.5, optim} × by_residual {no, yes} ×
   rotation {none, the client's own `.ivf.rot` random, OPQ, PCA}. The client already loads a rotation.
B. **A smarter ENCODER, same FAISS decoder** (the file format does not change, only the build machine works harder): choose the rounding of each vector by coordinate descent so that the
   error in the SCORE is minimal, not the error of the vector: (i) error orthogonal to the vector itself (ScaNN's anisotropic loss, SAQ/CAQ code adjustment, arXiv 2509.12086);
   (ii) weighted by the covariance of real queries, eᵀ·C_q·e. Apply to 6 bits and to 8 bits (is 8-bit then better than today at the same size?).
C. Bits by importance: after PCA, give each group of dimensions its own width (8/6/4…) with one step size for all (rot192-i8i4 of the repository lost because it dropped 64 dimensions and
   used 4 bits; try all 256 dimensions at 160/176/192/200/208/224 bytes; SAQ's dynamic programme for the split). As 2-3 FAISS scalar quantizers side by side.
D. RaBitQ 5-7 bits again, with B's adjustment, against f32.
First print the bound: for each candidate the mean squared score error over real (query, neighbour) pairs next to SQ8's; drop what is >1.2× SQ8 before spending time on recall.
Then for the survivors: scan speed (normal/weak, AVX2 and plain), size of index and weekly delta, what the device's delta merge/retrain needs, is a second download needed for whom.
Table: bytes, disk MB, download MB (zstd and with A2 of size-vectors2), all recalls with ±, ms. Result prbody/size-vectors4-fix. No PR, no comments. Save to wip after every step.
