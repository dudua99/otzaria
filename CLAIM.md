claim fix-size-vectors2
start: 2026-12-24T08:59:40Z worker 99-U1
what: size-vectors2 lossless saving on the real vectors
instructions: notes/size-vectors2.md + notes/size.md + prbody/size-vectors-fix
wip: wip/fix-size-vectors2 (not yet)
next: download parts, measure A2/I1/keys
heartbeat: 2026-12-24T09:03:09Z
done so far:
- downloaded parts + keys from release vectors-daas-p256-keyed-v44-20261218123905, SHA-256 match manifest; base.ivf.faiss uncompressed SHA ceb76334.. ok
- layout: IwSq header 4,229,304 B, then 4096 lists (codes n*256 then ids n*8), nothing after; lists 366..11963
- I1: all 11,567,270 ids found in keys.olk; zigzag varint delta per list = 16,919,231 B raw (ids 92,538,160)
running: zstd sizes of streams (scripts/streams.py + scripts/zs.py, ~30 min). rerun: see prbody when pushed
next: round-trip decoder + SHA, timing one core, keys sorted-delta bound, write prbody/size-vectors2-fix
done: prbody/size-vectors2-fix 326fe6c335a025aa982ddb987cce2538a6022975 (2026-12-24T09:20:08Z) SCOUT DONE, 270.7 MB = 9.52% lossless, QUESTION.md
