# size-vectors2 - final numbers on the published keyed base (24.12)

Continue prbody/size-vectors-fix (scripts there). The pilot settled part B: every smaller code loses quality → SQ8 stays, don't repeat it.
The files that were missing (release assets download from github.com works by exact name):
B=https://github.com/Otzaria/SeforimLibrary/releases/download/vectors-daas-p256-keyed-v44-20261218123905
- $B/otzaria-vectors-bda2b58a-v44-base.ivf.faiss.zst.part-000 (1,992,294,400) and .part-001 (719,326,335) → cat | zstd -d
- $B/otzaria-vectors-bda2b58a-v44-base.manifest.json, $B/keys.olk (123,421,864, not compressed), $B/keys.oka (8,735,584), validation.json, gates.json
Measure on the REAL file, part A only (lossless, installed files byte-identical, SHA-256 checked after the round trip):
1. A2 (each list's codes minus the list's per-dimension median) with zstd -10 and -19; 2. I1 (ids as ordinals in the key file, delta, varint);
3. keys.olk / keys.oka: how much does zstd (and a delta of the sorted keys + zstd) save in the download? 4. everything together: bytes and % of 2.85 GB.
Cost on the device: seconds on one core at 40%, peak RAM (streaming, a list at a time), extra disk 0.
Then write QUESTION.md as ONE short Hebrew question (max 6 lines, numbers from the real file, which files in which repo change) for the
maintainers who work on the keyed layout (SeforimLibrary #320, still a draft). Total saving under 5% → say "not worth it" and no question.
Result prbody/size-vectors2-fix. No PR, no comments.
