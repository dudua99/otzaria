"""size-vectors: how small can the keyed IVF vectors be, at the same quality.

Two modes, the same measurements:

  full file (the real release, what the coordinator runs):
    python3 -I measure_vectors.py --index <v44 base>.ivf.faiss --keys keys.olk \
        --queries queries.f32 --out result-full.json
  pilot (vectors embedded here from a uniform sample of the library's windows):
    python3 -I measure_vectors.py --vectors p40k.f32 --plan-sample p40k.jsonl \
        --keys keys.olk --queries queries.f32 --nlist 128 --out result-pilot.json

Part A (lossless, download only: the installed index file stays byte-identical):
  A0 zstd -10 of the whole file (what build_library_vectors.sh publishes), -19, -19 --long=27
  A1 the file split into streams: per list the codes transposed (dimension-major), ids apart
  A2 A1 with each list's codes minus that list's per-dimension median (mod 256)
  A3 A1 with each code minus the previous code of its list (mod 256)
  A4 A1 with each code minus the SQ8 code of its list's centroid (mod 256): no side data
  H  order-0 entropy of A2's residuals per (list, dimension): what an arithmetic coder could reach
  I1 ids as the ordinal of their key's first window in the key file (the device holds that
     file): delta inside each list, zigzag varint, then zstd -19
Part B (lossy, needs a maintainer's decision; R4 of SeforimSemanticSearch's REQUIREMENTS):
  recall@10 / @50 against exact search over the present SQ8 vectors, for SQ6, SQ4, RaBitQ
  (multi-bit), PQ; bytes per vector; search time per query on one thread.
"""
import argparse, json, struct, sys, time
import numpy as np
import faiss
import zstandard as zstd
KEEP = []  # SWIG objects an IndexPreTransform points to


def zsize(data, level, long=None, threads=4):
    p = zstd.ZstdCompressionParameters.from_level(level, threads=threads,
                                                  window_log=long or 0, enable_ldm=bool(long))
    return len(zstd.ZstdCompressor(compression_params=p).compress(data))


def key_ordinals(path):
    """key (u64 as stored by the index, i.e. int64) -> ordinal of its first window, table order."""
    b = open(path, 'rb').read()
    table, _lines, windows = struct.unpack_from('<QQQ', b, len(b) - 64)
    books = struct.unpack_from('<I', b, len(b) - 64 + 24)[0]
    keys = np.empty(windows, np.uint64); at = 0
    for i in range(books):
        _bid, off, _nl, nw, _rel = struct.unpack_from('<qQIII', b, table + 32 * i)
        keys[at:at + nw] = np.frombuffer(b, '<u8', nw, off); at += nw
    assert at == windows
    keys = keys.view(np.int64)  # the index stores the key as int64: sort in that order
    order = np.argsort(keys, kind='stable')
    sk = keys[order]
    first = np.ones(len(sk), bool); first[1:] = sk[1:] != sk[:-1]
    return sk[first], order[first]


def varint_bytes(u):
    n = np.ones(len(u), np.int64); v = u.copy()
    for _ in range(9):
        v >>= np.uint64(7); n += (v > 0)
    return n


def lists_of(ivf):
    inv = ivf.invlists; d = ivf.code_size
    for l in range(ivf.nlist):
        n = inv.list_size(l)
        if n == 0:
            yield l, np.zeros((0, d), np.uint8), np.zeros(0, np.int64); continue
        codes = faiss.rev_swig_ptr(inv.get_codes(l), n * d).copy().reshape(n, d)
        ids = faiss.rev_swig_ptr(inv.get_ids(l), n).copy()
        yield l, codes, ids


def part_a(index_bytes, ivf, keyfile, out):
    r = {}
    t = time.time(); r['file_bytes'] = len(index_bytes)
    r['A0_zstd10'] = zsize(index_bytes, 10)
    r['A0_zstd19'] = zsize(index_bytes, 19)
    r['A0_zstd19_long27'] = zsize(index_bytes, 19, long=27)
    r['A0_seconds'] = round(time.time() - t, 1)
    n = ivf.ntotal; d = ivf.code_size
    r['codes_bytes'] = n * d; r['ids_bytes'] = n * 8
    r['other_bytes'] = len(index_bytes) - n * d - n * 8
    cent = ivf.quantizer.reconstruct_n(0, ivf.nlist)
    ccodes = ivf.sq.compute_codes(np.ascontiguousarray(cent, dtype=np.float32))
    t4 = []
    t1 = []; t2 = []; t3 = []; ids_all = []; med = []; H = 0.0; sizes = []
    for l, c, ids in lists_of(ivf):
        sizes.append(len(ids)); ids_all.append(ids)
        if len(ids) == 0:
            med.append(np.zeros(d, np.uint8)); continue
        t1.append(np.ascontiguousarray(c.T).tobytes())
        m = np.median(c, axis=0).astype(np.uint8); med.append(m)
        res = (c.astype(np.int16) - m).astype(np.uint8)
        t2.append(np.ascontiguousarray(res.T).tobytes())
        t4.append(np.ascontiguousarray((c.astype(np.int16) - ccodes[l]).astype(np.uint8).T).tobytes())
        prev = np.vstack([m[None, :], c[:-1]])
        t3.append(np.ascontiguousarray((c.astype(np.int16) - prev).astype(np.uint8).T).tobytes())
        for j in range(d):
            cnt = np.bincount(res[:, j], minlength=256); p = cnt[cnt > 0] / len(ids)
            H += -(p * np.log2(p)).sum() * len(ids) / 8
    ids = np.concatenate(ids_all)
    ids_z = zsize(ids.tobytes(), 19)
    other = r['other_bytes']
    r['ids_zstd19'] = ids_z
    r['A1_transposed_zstd10'] = zsize(b''.join(t1), 10) + ids_z + other
    r['A1_transposed_zstd19'] = zsize(b''.join(t1), 19) + ids_z + other
    r['A2_minus_median_zstd10'] = zsize(b''.join(t2), 10) + ids_z + other + len(med) * d
    r['A2_minus_median_zstd19'] = zsize(b''.join(t2), 19) + ids_z + other + len(med) * d
    r['A4_minus_centroid_code_zstd10'] = zsize(b''.join(t4), 10) + ids_z + other
    r['A4_minus_centroid_code_zstd19'] = zsize(b''.join(t4), 19) + ids_z + other
    r['A3_minus_previous_zstd19'] = zsize(b''.join(t3), 19) + ids_z + other
    r['H_codes_order0_bound'] = int(H)
    if keyfile:
        sk, first = keyfile
        pos = np.searchsorted(sk, ids)
        found = (pos < len(sk)) & (sk[np.minimum(pos, len(sk) - 1)] == ids)
        r['I1_ids_in_keyfile'] = int(found.sum()); r['I1_ids_total'] = int(len(ids))
        if found.all():
            ords = first[pos].astype(np.int64)
            off = 0; enc = []; mono = 0
            for s in sizes:
                o = ords[off:off + s]; off += s
                if s == 0: continue
                dl = np.diff(np.concatenate([[0], o]))
                mono += int((dl[1:] > 0).all())
                zz = ((dl << 1) ^ (dl >> 63)).astype(np.uint64)
                enc.append(zz)
            zz = np.concatenate(enc)
            r['I1_lists_monotonic'] = mono; r['I1_lists'] = int(sum(1 for s in sizes if s))
            r['I1_varint_bytes'] = int(varint_bytes(zz).sum())
            # zstd over the varint stream itself
            out_b = bytearray()
            for v in zz.tolist():
                while v >= 0x80: out_b.append((v & 0x7f) | 0x80); v >>= 7
                out_b.append(v)
            r['I1_varint_zstd19'] = zsize(bytes(out_b), 19)
    r['list_sizes'] = {'min': int(min(sizes)), 'max': int(max(sizes)), 'mean': float(np.mean(sizes))}
    out['A'] = r


def sq_index(d, nlist, qtype, xt, x, ids):
    q = faiss.IndexFlatIP(d)
    ix = faiss.IndexIVFScalarQuantizer(q, d, nlist, qtype, faiss.METRIC_INNER_PRODUCT)
    ix.by_residual = False; ix.cp.seed = 1234
    ix.train(xt); ix.add_with_ids(x, ids); return ix


def recall(I, T, k):
    return float(np.mean([len(set(a[:k]) & set(b[:k])) / k for a, b in zip(I, T)]))


def part_b(base, x, ids, xq, nlist, out):
    """base: the SQ8 index (production's). x: f32 vectors (pilot) or decoded SQ8 (full)."""
    d = x.shape[1]; r = {}
    sq8dec = base.sq.decode(base.sq.compute_codes(x))
    flat = faiss.IndexFlatIP(d); flat.add(sq8dec)
    _, Tsq8 = flat.search(xq, 50); Tsq8 = ids[Tsq8]
    flat32 = faiss.IndexFlatIP(d); flat32.add(x); _, T32 = flat32.search(xq, 50); T32 = ids[T32]
    # Training sample as build_ivf.py: at most 256 points per list, fixed seed
    rs = np.random.RandomState(1234)
    xt = x if len(x) <= 256 * nlist else x[np.sort(rs.choice(len(x), 256 * nlist, replace=False))]
    cands = {
        'SQ8': lambda: base,
        'SQ6': lambda: sq_index(d, nlist, faiss.ScalarQuantizer.QT_6bit, xt, x, ids),
        'SQ4': lambda: sq_index(d, nlist, faiss.ScalarQuantizer.QT_4bit, xt, x, ids),
    }
    for bits in (4, 5, 6, 7):
        def mk(bits=bits):
            q = faiss.IndexFlatIP(d)
            ix = faiss.IndexIVFRaBitQ(q, d, nlist, faiss.METRIC_INNER_PRODUCT, True, bits)
            ix.train(xt); ix.add_with_ids(x, ids); return ix
        cands[f'RaBitQ{bits}'] = mk
    def pq(m):
        def mk():
            q = faiss.IndexFlatIP(d)
            ix = faiss.IndexIVFPQ(q, d, nlist, m, 8, faiss.METRIC_INNER_PRODUCT)
            ix.train(xt); ix.add_with_ids(x, ids); return ix
        return mk
    cands['PQ128'] = pq(128); cands['PQ64'] = pq(64)
    # Uncentered PCA rotation (the eigenvectors of E[x x^T], as rot192-i8i4 of the oxv format):
    # a centered PCA would break inner-product ranking. FAISS LinearTransform without bias.
    w, V = np.linalg.eigh((xt.T.astype(np.float64) @ xt) / len(xt))
    V = V[:, ::-1]
    def rot(out_dim, qtype):
        def mk():
            lt = faiss.LinearTransform(d, out_dim, False)
            faiss.copy_array_to_vector(np.ascontiguousarray(V[:, :out_dim].T, dtype=np.float32).ravel(), lt.A)
            lt.is_trained = True
            q = faiss.IndexFlatIP(out_dim)
            ivf = faiss.IndexIVFScalarQuantizer(q, out_dim, nlist, qtype, faiss.METRIC_INNER_PRODUCT)
            ivf.by_residual = False; ivf.cp.seed = 1234
            ix = faiss.IndexPreTransform(lt, ivf)
            KEEP.append((lt, q, ivf)); ix.train(xt); ix.add_with_ids(x, ids); return ix
        return mk
    cands['ROT192_SQ8'] = rot(192, faiss.ScalarQuantizer.QT_8bit)
    cands['ROT256_SQ6'] = rot(256, faiss.ScalarQuantizer.QT_6bit)
    cands['ROT224_SQ6'] = rot(224, faiss.ScalarQuantizer.QT_6bit)
    for name, mk in cands.items():
        try:
            t = time.time(); ix = mk(); build = time.time() - t
        except Exception as e:  # a variant this FAISS cannot build
            r[name] = {'error': str(e)[:200]}; continue
        row = {'code_size': int(faiss.extract_index_ivf(ix).code_size), 'build_s': round(build, 1)}
        faiss.omp_set_num_threads(1)
        for npb in sorted({max(1, nlist // 64), max(1, nlist // 16), nlist}):
            faiss.extract_index_ivf(ix).nprobe = npb
            if name.startswith('RaBitQ'):
                p = faiss.IVFRaBitQSearchParameters(); p.nprobe = npb; p.qb = 8
                t = time.time(); _, I = ix.search(xq, 50, params=p); dt = time.time() - t
            else:
                t = time.time(); _, I = ix.search(xq, 50); dt = time.time() - t
            row[f'nprobe{npb}'] = {
                'r10_vs_sq8exact': round(recall(I, Tsq8, 10), 4), 'r50_vs_sq8exact': round(recall(I, Tsq8, 50), 4),
                'r10_vs_f32': round(recall(I, T32, 10), 4), 'r50_vs_f32': round(recall(I, T32, 50), 4),
                'ms_per_query_1thread': round(dt * 1000 / len(xq), 3)}
        faiss.omp_set_num_threads(4)
        r[name] = row
        print(name, json.dumps(row), flush=True)
    out['B'] = r


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--index'); ap.add_argument('--vectors'); ap.add_argument('--plan-sample')
    ap.add_argument('--keys'); ap.add_argument('--queries', required=True)
    ap.add_argument('--nlist', type=int, default=4096); ap.add_argument('--out', required=True)
    ap.add_argument('--skip-b', action='store_true')
    ap.add_argument('--near-dup', action='store_true',
                    help='count codes whose nearest other code is at cosine >= 0.995 / 0.99 / 0.98 (SQ8 scores, nprobe 1)')
    a = ap.parse_args()
    d = 256
    xq = np.fromfile(a.queries, np.float32).reshape(-1, d)
    out = {'queries': len(xq), 'faiss': faiss.__version__}
    kf = key_ordinals(a.keys) if a.keys else None
    if a.index:
        data = open(a.index, 'rb').read()
        ix = faiss.read_index(a.index)
        ivf = faiss.downcast_index(faiss.extract_index_ivf(ix))
        assert not ivf.by_residual, 'the keyed index is non-residual'
        x = None
        if not a.skip_b or a.near_dup:  # decoded SQ8, as the spec asks: exact over the present 8-bit vectors
            codes = np.concatenate([c for _, c, _ in lists_of(ivf)])
            ids = np.concatenate([i for _, _, i in lists_of(ivf)])
            x = ivf.sq.decode(codes)
            x /= np.linalg.norm(x, axis=1, keepdims=True)
    else:
        x = np.fromfile(a.vectors, np.float32).reshape(-1, d)
        ids = np.array([int(json.loads(l)['key'][:16], 16) for l in open(a.plan_sample)], np.uint64).view(np.int64)
        ivf = sq_index(d, a.nlist, faiss.ScalarQuantizer.QT_8bit, x, x, ids)
        ivf.nprobe = max(1, a.nlist // 64)
        data = faiss.serialize_index(ivf).tobytes()
    out['n'] = int(ivf.ntotal); out['nlist'] = int(ivf.nlist)
    part_a(data, ivf, kf, out)
    print(json.dumps(out['A'], indent=1), flush=True)
    if a.near_dup and x is not None:
        ivf.nprobe = 1
        D, I = ivf.search(np.ascontiguousarray(x), 2)
        best = np.where(I[:, 0] == ids, D[:, 1], D[:, 0])
        out['near_dup'] = {str(t): int((best >= t).sum()) for t in (0.995, 0.99, 0.98)}
        print('near_dup', out['near_dup'], flush=True)
    if not a.skip_b and x is not None:
        part_b(ivf, x, ids, xq, ivf.nlist, out)
    json.dump(out, open(a.out, 'w'), indent=1)


if __name__ == '__main__':
    main()
