SCOUT DONE
MAINTAINER DECISION: a new download format for the keyed base (SeforimLibrary build + SeforimSemanticSearch crates/api unpack) saves 270.7 MB = 9.52% of the download, byte-identical install. QUESTION.md is the question for the maintainers of SeforimLibrary #320.

Unit: size-vectors2 (worker 99-U1, 24.12). Continues prbody/size-vectors-fix (part B closed there: SQ8 stays). No branch in a code repository, no PR, no comments.

## The real file (release vectors-daas-p256-keyed-v44-20261218123905)
Parts + keys.olk + keys.oka downloaded by exact name; SHA-256 of every part, of keys.* and of the decompressed base (ceb76334…) = manifest.
base.ivf.faiss 3,057,988,584 B: IwSq header 4,229,304 B, then 4096 lists (codes n×256, then ids n×8), nothing after. Lists 366…11,963 codes.

## Part A on the real file (bytes)
| stream | today | new | saved |
|---|---|---|---|
| index (zstd -10 whole file) | 2,711,620,735 | – | |
| A1 codes transposed per list | | 2,595,865,969 codes + 92.54 M ids + 3.92 M header | 19.3 MB (0.7%) |
| A2 codes minus each list's per-dimension median, transposed, zstd -10 | | 2,445,173,005 + medians 841,565 | 149.9 MB more (5.3%) |
| I1 ids as ordinals in keys.olk, delta per list, zigzag varint, zstd -19 | 92,540,287 (ids zstd -19) | 12,618,851 | 79.9 MB (2.8%) |
| keys.olk zstd -19 (-10: 102,865,992) | 123,421,864 | 101,897,567 | 21.5 MB (0.8%) |
| keys.oka zstd -19 | 8,735,584 | 8,583,972 | 0.15 MB |
| **download total** | **2,843,778,183** | **2,573,038,452** | **270.7 MB = 9.52%** |
Rejected: zstd -19 of the whole file 2,712,801,502 (+1.2 MB, worse); A2 at -19 2,446,336,050 (worse than -10, 135× slower);
keys sorted + delta: 76.5 MB + the order of the keys ≥ 35.2 MB (log2 n!) = ≥ 111.7 MB > 98.1 MB of plain zstd → no.
All 11,567,270 ids are keys of keys.olk (0 missing); 16 of 4096 lists are in ordinal order (so the order is stored as is, zigzag).

## Lossless proof
scripts/pack.py unpack2 rebuilds the file from hdr/med/a2t/i1 + keys.olk: SHA-256 ceb763346db16e9cbfe5cb9022725389770679e9d9d8cd92b5d9c3ee2fa57a8b in 5 of 5 runs (= manifest ivf.index.sha256). Same file → same search results and speed by construction.

## Device cost (taskset one core, median of 5, numpy prototype)
today zstd -d of the parts 7.7 s / 51 MB peak RSS; new unpack 9.7 s / 222 MB peak RSS (of it ~123 MB is keys.olk mapped read-only); weak (40% of a core) ≈ 19 s → 24 s (+5 s); extra disk 0 (streamed, a list at a time; keys.olk is installed anyway).
Against it: 270.7 MB less at 10 Mbit/s = 3.6 min less download.

## Open points for the maintainers (QUESTION.md)
1. format change in two repos: SeforimLibrary .github/scripts/vectors/build_library_vectors.sh keyed_files() (1033-1039) + artifact_io.py pack; SeforimSemanticSearch crates/api/src/update.rs join() (691) + the manifest (new compression value, per-stream sha256).
2. REQUIREMENTS.md:55 "No from-scratch components where a library provides one": the median filter and the varint are ~60 lines, no library does this for FAISS IVF lists.
3. I1 ties the base to its keys.olk (already installed and checked first by update.rs:736); a delta release would need the same for its new ids.
4. Timing: keyed is still off for users (LIBRARY_VECTORS_KEYED), so a change now costs nobody a second download.

Reproduce: scripts/streams.py base.ivf.faiss keys.olk s → scripts/zs.py LEVEL files (zs.log has every number) → scripts/pack.py pack s p → taskset -c 0 python3 -I scripts/pack.py unpack2 p keys.olk out.ivf.faiss.
Local visual check: not relevant (no UI).
