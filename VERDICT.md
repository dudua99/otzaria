NOT READY
OWNER DECISION: lists kept compressed on disk save 518-593 MB (16.9-19.4% of the 3.06 GB base) with bit-identical results, but the warm smart search is slower: +35 ms on one core (whole action +16% normal, +18% weak), within 5% only with 4 decode threads (+3.8%). Cold on a fast disk is slower too (+41 ms one core); on a 100 MB/s disk about equal. Filters of a few books: 1.5-21 ms instead of 0.02-2.3 ms (64-code blocks).

Unit: size-vectors3 (worker 99-U10, 24.12). Measured on the REAL v44 keyed base (release vectors-daas-p256-keyed-v44-20261218123905, parts downloaded by exact name, decompressed SHA-256 ceb76334…a8b = manifest). FAISS = the engine's own prefix faiss-v1.16.1-4bef910a86e6 (x86_64-unknown-linux-gnu, release asset). No branch in a code repository, no PR, no comments. Prototype code in c/ (not a patch: it does not pass).

## Format measured
Per list: codes minus the list's per-dimension median (A2), mod 256, transposed dimension-major, cut into blocks of B codes, each block coded alone; a block table (u64 per block) + medians (1 MB) + ids. Search = a FAISS `ReadOnlyInvertedLists` subclass (c/proto.cpp `CompressedIL`): get_codes decodes the probed list, release_codes recycles the buffer, prefetch_lists issues MADV_WILLNEED for the probed lists' compressed bytes and (threads > 0) hands them to decode workers; FAISS's own IVF search and SQ8 scoring run unchanged.

## 1. Codecs (sample: every 8th list, 512 lists, 363 MB of codes; results/m_B*.json; ratio = coded/raw codes; decode MB/s one core)
| codec | B=64 | B=128 | B=256 | B=512 | whole list | decode MB/s (B=256) |
|---|---|---|---|---|---|---|
| zstd -1 / -3 / -10 | 0.8287 | 0.8266 | 0.8261 | 0.8262 | 0.8258 | 870 / 755 / 749 |
| Huffman alone (huf0) | 0.8280 | 0.8263 | 0.8259 | 0.8261 | 0.8258 | 718 |
| FSE alone | 0.8323 | 0.8270 | 0.8247 | 0.8237 | 0.8234 | 432 |
| rANS 4x16 order 0 (htscodecs) | 0.8311 | 0.8260 | 0.8235 | 0.8223 | 0.8219 | 583 |
| **rANS 32x16 order 0, SIMD (htscodecs)** | 0.8362 | 0.8286 | **0.8248** | 0.8230 | 0.8221 | **1,508** |
| rANS order 1 (4x16 / 32x16) | 0.997 | 0.969 | 0.915 | 0.875 | 0.828 | 160-670 |
| bit packing, width per (block, dim) (FOR) | 0.9269 | 0.9408 | 0.9602 | 0.9781 | 0.9982 | 1,113 (scalar) |
| FOR + exceptions (PFOR) | 0.9331 | 0.9106 | 0.8999 | 0.9022 | 0.8974 | 480 (scalar) |
| pcodec (python, B=256, every 64th list) | | | 0.8246 | | | 579 |
| order-0 entropy bound: per (list, dim) / per list | | | | | 0.8109 / 0.8190 | |
All decode back to the original bytes (checked block by block). Every entropy coder sits at 0.82-0.83 and the bound per (list, dim) is 0.811: no codec can save much more from A2 (smaller codes = size-vectors4). OpenZL not tried (same order-0 plateau).

## 2. Full file (all 4096 lists; c/proto build; decodeall = 4096 of 4096 lists byte-identical, codes and ids)
| variant | codes | file (+4.2 MB IVF header) | saved vs 3,057,988,584 | decode all, one core |
|---|---|---|---|---|
| rANS32x16 B=256, ids raw | 2,441,994,640 | 2,540,253,964 | 517.7 MB (16.9%) | 3.0 s (weak 5.3 s) |
| same, ids as 24-bit key-file ordinals | | 2,482,417,614 | 575.6 MB (18.8%) | |
| same, ids delta+varint per list | | 2,464,667,803 | 593.3 MB (19.4%) | |
| rANS32x16 B=64, ids raw | 2,475,774,619 | 2,575,118,183 | 482.9 MB (15.8%) | 4.5 s |
| Huffman B=256, ids raw | 2,444,970,418 | 2,543,229,742 | 514.8 MB (16.8%) | 5.8 s |
| zstd -1 B=512, ids raw | 2,445,955,079 | 2,544,033,891 | 514.0 MB (16.8%) | 3.6 s |
If the installed file is the downloaded file: 2,482,417,614 + keys.olk + keys.oka = 2,614,575,062 vs 2,843,778,183 published = 229.2 MB less download (8.1%), no unpack step (size-vectors2's download-only format: 270.7 MB).

## 3. Search time (500 of the 550 queries of size-vectors-fix embedded with model-daas-p256-e4l8-v2; k=320, nprobe 64 as the engine's unfiltered search; p50)
FAISS alone (results/warm.log, cold in action3.log):
| | today | rANS B=256 | rANS B=64 | Huffman B=256 | zstd1 B=512 |
|---|---|---|---|---|---|
| warm, 1 core | 6.0 ms | 41.0 ms | 48.8 ms | 54.8 ms | 56.5 ms |
| warm, 4 cores (3 decode workers + scan) | 6.0 ms | 17.3 ms | 19.1 ms | 22.6 ms | 21.1 ms |
Whole action = embed the query (ORT 1.29, 1 thread, MatMulNBits graph, 16 tokens p50: 299 ms normal, 598 ms weak) + search, one process (scripts/action.py + c/protolib.cpp), rANS B=256:
| profile | today | new | added |
|---|---|---|---|
| normal, 1 core, warm | 221.5 ms | 260.1 ms | +38.6 ms (+16.2% mean) |
| normal, 4 cores, warm | 218.9 ms | 226.9 ms | +8.0 ms (+3.8%) |
| weak (1 core at 40%), warm | 508.8 ms | 606.7 ms | +97.9 ms (+18.4%) |
| normal, 1 core, cold (lists cold, centroids in cache, engine's WILLNEED) | 259.6 ms (search 36.0) | 301.0 ms (search 79.2) | +41.4 ms (+16.8%) |
| normal, 4 cores, cold | 259.2 ms | 272.6 ms | +13.4 ms (+4.6%) |
| normal, 1 core, cold, disk 100 MB/s (blkio throttle) | 620.8 ms (search 411.9) | 634.9 ms (search 442.5) | +14.1 ms p50 (-1.6% mean) |
| weak, cold | 557.5 ms | 643.4 ms | +85.9 ms (+15.3%) |
| weak, cold, disk 100 MB/s | 880.9 ms | 930.3 ms | +49.4 ms (+3.6%) |
Cold reads 52 MB a query today vs 43 MB new (blkio counters). results/cold.log (proto, today 100 vs new 82 ms) is NOT valid: there only the today side paid the 4 MB of centroids (FAISS maps them from the same file); action3.log is the fair run.
Peak RAM of the new path: buffers of one list per decode thread (max list 11,963 codes = 3.1 MB) — 78 MB RSS on a cold run vs 71 MB today (mapped pages counted).

## 4. Filters (the engine scores a filter's runs itself, layout.rs score_runs; emulated on 100 queries, one core; blocks decoded only where a run lies; results/filter.log)
| filter (codes) | today warm | B=256 warm | B=64 warm | today cold | B=64 cold | B=256 cold |
|---|---|---|---|---|---|---|
| 1 book (300) | 0.018 ms | 5.1 ms | 1.5 ms | 14.9 ms | 20.1 ms | 23.6 ms |
| 1 book (1,500) | 0.28 ms | 23.0 ms | 6.8 ms | 67.4 ms | 81.0 ms | 92.8 ms |
| 1 book (6,000) | 0.70 ms | 18.5 ms | 6.6 ms | 50.3 ms | 60.6 ms | 73.9 ms |
| 1 book (17,907) | 2.3 ms | 55.6 ms | 20.1 ms | 135.1 ms | 164.0 ms | 219.2 ms |
| 3 books (4,500) | 1.0 ms | 68.2 ms | 20.9 ms | 167.1 ms | 196.0 ms | 262.8 ms |
| 2,000 consecutive books (2.37 M; 64 nearest lists that hold any) | 10.9 ms | 20.8 ms | 10.4 ms | 19.7 ms | 28.5 ms | 27.2 ms |
| 2,000 random books (2.88 M) | 16.0 ms | 42.5 ms | 36.5 ms | 52.1 ms | 71.7 ms | 61.2 ms |
Cold here = no WILLNEED on either side (results/filter_b64_cold.json; the B=64 cold rows of filter.log overlapped another run and are void). The engine caches a filter's runs for the last eight filters; a cache of the decoded codes of small filters (≤ 20,000 codes = ≤ 5 MB) would make the 2nd+ search under the same filter as fast as today — not built.
A book's codes are scattered: 1,500 codes lie in ~460 different blocks, so a small filter decodes ~100x more than it scores. Scores identical in every case (100/100 per filter; 2,000/2,000 queries for all 7 filters in results/proof_filtered.json).

## 5. Ids (scripts/ids.py, c/idmap.c)
All 11,567,270 ids are keys of keys.olk (both files hold the same 8-byte keys; keys.olk has 12,725,971 windows, aliases share a code). On disk: raw 92.5 MB; 24-bit ordinal (direct access) 34.7 MB; delta+varint per list 17.0 MB; block-of-64 FOR deltas 25.7 MB; even if each list were re-ordered by ordinal 15.9 MB. Turning ordinals back into keys costs 12.5 ms a query if done for every probed slot (FAISS reads ids while scanning) and 0.021 ms for only the final 320 — so ordinals pay only if FAISS returns positions (list, offset) and the engine maps the final k (its key directory already maps positions to windows). keys.olk itself cannot drop its keys (it is the line map); what repeats is the base's 92.5 MB of ids.

## 6. Everything that writes (one core)
- Re-encode the whole base (median + transpose + rANS B=256): 17.2 s normal, 38.1 s weak; decode all 3.0 s / 5.3 s. Prototype held the output in RAM; a real writer streams one list at a time (a list ≤ 3.1 MB).
- Weekly delta: deltas are their own small segments, the base is not rewritten; compaction = decode all + encode all ≈ 20 s normal / 43 s weak, writing 2.5 GB instead of 3.06 GB.
- Retrain (relists every code, today 15.7 s / 113 MB on the M4): the codes of a new list come from all old lists, and A2 needs the whole new list for its median. Either a transient decoded copy (+2.96 GB disk during the retrain, +~20 s) or many passes over the compressed base at ≤ a few hundred MB RAM (R9). Not run (no retrain assignment file in the cloud).
- Hash check: SHA-256 of the file 3.97 s → 3.13 s (smaller file).
- Engine code that reads codes/ids from the mapping and would need the block decoder: ivf/layout.rs (score_codes, code, ids), ivf/merge.rs, ivf/prefetch.rs, keyed_set/mod.rs, line-keys/src/directory.rs, api coverage.rs + nearest.rs. REQUIREMENTS.md 1 ("FAISS's built-in features only … no from-scratch index or search code") and "no from-scratch components": the InvertedLists subclass is FAISS's extension point, the codec is a library (htscodecs, BSD), but the median/transpose/block table are our own code.

## 7. Proof
- decodeall: 4096/4096 lists byte-identical (codes and ids) for rANS B=256, rANS B=64, Huffman B=256, zstd1 B=512.
- 2,000 queries (550 real + 1,450 from stored vectors + noise, q2000): ids AND scores bit-identical 2,000/2,000 unfiltered (results/proof_unfiltered.json); filtered scores identical (results/proof_filtered.json).

## Owner decision (trade-off)
Best point: rANS32x16 B=256 + ids as 24-bit ordinals: -575.6 MB disk (18.8%), -229 MB download with no unpack. Price: warm search +35 ms on one core (action +16%, weak +18%); +8 ms (+3.8%) when 3 extra cores decode; small filters 1.5-20 ms instead of 0.02-2 ms (B=64). Weaker CPUs without AVX2 decode slower than measured here (this Xeon has AVX-512; the scalar rANS 4x16 runs 0.58 GB/s vs 1.5 GB/s). By the unit's rule (warm ≤ +5% on weak, cold not slower) it does NOT pass.

Reproduce: scripts/unz.py out parts → c/proto build base r32x16o0 256 out.cvl → c/proto decodeall base out.cvl → c/proto search base out.cvl queries.f32 500 0|3 [cold] → c/proto filter … slot_book.u16 (scripts/slotbook.py) → scripts/action.py c/libsv3.so (protolib.cpp) … (COLD=1 CENTROIDS_HOT=1, weak: c/weak.sh = cgroup cpu 40 ms/100 ms + one core, HDD=1 = blkio 100 MB/s). Build: gcc/g++ -O3 -march=x86-64-v2 against facebook/zstd libzstd, samtools/htscodecs, Cyan4973/FiniteStateEntropy (huf/fse) and the FAISS prefix (libfaiss.a + libopenblas.a); see c/README.
Local visual check: not relevant (no UI).
