claim: fix-size-vectors3
time: 2026-12-24T15:01:04Z
worker: 99-U10
instructions: WORKER.md + notes/size-vectors3.md (+ notes/size-vectors2.md, prbody/size-vectors-fix, prbody/size-vectors2-fix)
plan: measure on-disk compressed IVF lists (A2 residual + per-block codecs), decode-on-probe search time, ids, write path; result prbody/size-vectors3-fix
wip: wip/fix-size-vectors3 (not yet)

progress 2026-12-24T15:03:45Z:
wip: wip/fix-size-vectors3 fbb8c75
done so far:
- v44 keyed base downloaded + decompressed (sha256 = manifest); model downloaded; FAISS prefix faiss-v1.16.1-4bef910a86e6 x86_64 fetched (release asset by exact name)
next: C harness for per-block codecs (zstd 1/3/10, huf, fse, rans4x16/32x16, FOR/PFOR) on a 1/8 list sample, then C++ InvertedLists subclass for search timing
heartbeat 2026-12-24T15:12:11Z: wip 2b41233. done: codec harness (c/codecs.c), C++ InvertedLists prototype (c/proto.cpp, links the engine's FAISS prefix), huf256 full: -17.4% codes, warm search 7.4 -> 67 ms serial, identical. next: codec matrix (running, results/m_B*.json), parallel decode, cold/weak/HDD, filters, ids, write path
heartbeat 2026-12-24T15:31:19Z: wip d9ef8bc — warm fails (+16% normal, +18% weak action), cold wins; next: filters, write path, report
heartbeat 2026-12-24T15:56:19Z: wip 85b5ad5 has final/ draft VERDICT+BODY. next: wait filtered 2000-query proof, rerun B=64 cold filters (overlapped), push prbody/size-vectors3-fix
done: prbody/size-vectors3-fix 8e25710c9248653716b168d91efd46d16f712717 2026-12-24T16:03:49Z
