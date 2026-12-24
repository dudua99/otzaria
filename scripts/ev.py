"""size-vectors4 evaluation: codes vs the exact f32 search over whole IVF lists.
usage: ev.py stage   (stage = bound | recall | encB | mixed | rabitq | speed)  — reads /tmp/w/s/*.npy/f32"""
import sys, json, time, numpy as np, faiss
S = '/tmp/w/s/'; d = 256
import os
SMALL = os.environ.get('SMALL')
U = np.fromfile(S + ('u1600.f32' if SMALL else 'universe.f32'), np.float32).reshape(-1, d)
Q = np.fromfile(S + 'queries.f32', np.float32).reshape(-1, d)
kinds = np.array([json.loads(l)['kind'] for l in open(S + 'queries.jsonl', encoding='utf-8')])
ulist = np.load(S + 'u_list.npy')[::60] if SMALL else np.load(S + 'u_list.npy'); sel = np.load(S + 'sel.npy')
inside = np.isin(np.load(S + 'qprobe.npy')[:, 0], sel)
rng = np.random.default_rng(20261224); part = rng.permutation(len(Q)) % 3   # 0,1 = dev, 2 = unseen
fit, dev, test = part == 0, part == 1, part == 2   # fit: encoder/loss fitting; dev: bound + choices; test: final numbers only
T = np.fromfile(S + 'train.f32', np.float32).reshape(-1, d) if __import__('os').path.exists(S + 'train.f32') else U
K = 80
def topk(Qm, X, k):
    out = np.empty((len(Qm), k), np.int64)
    for s in range(0, len(Qm), 500):
        sc = Qm[s:s + 500] @ X.T; p = np.argpartition(-sc, k, axis=1)[:, :k]
        o = np.argsort(-np.take_along_axis(sc, p, 1), axis=1); out[s:s + 500] = np.take_along_axis(p, o, 1)
    return out
truth = topk(Q, U, K)
def recalls(Xd, extra=None):
    """Xd: decoded vectors (score = q·Xd) or callable(Qm)->scores."""
    got = topk(Q, Xd, K)
    r = {}
    for k in (10, 50, 80):
        r[k] = np.array([len(np.intersect1d(truth[i, :k], got[i, :k], assume_unique=True)) / k for i in range(len(Q))])
    return r
# (query, neighbour) pairs of the dev queries for the bound
pi = np.repeat(np.where(dev)[0], K); pj = truth[dev].ravel()
def bound(Xd):
    e = (Q[pi] * (Xd[pj] - U[pj])).sum(1); return float((e ** 2).mean())
C_list = {}
for l in sel:
    m = U[ulist == l].mean(0); C_list[int(l)] = m / np.linalg.norm(m)
CL = np.stack([C_list[int(l)] for l in sel])
CEN = CL[np.argmax(U @ CL.T, 1)]                    # residual: each vector to its nearest list centroid (my space), as FAISS assigns
def rot_random(seed=1234):
    q, r = np.linalg.qr(np.random.default_rng(seed).standard_normal((d, d))); return (q * np.sign(np.diag(r))).astype(np.float32)
def rot_pca(X):
    w, v = np.linalg.eigh((X.T @ X) / len(X)); return v[:, ::-1].astype(np.float32).copy()   # columns = components
ROT = {'none': None, 'rand': rot_random(), 'pca': rot_pca(T)}
def sq(qtype, rs='minmax', arg=0.0, resid=False, rot='none', X=U, Tr=T):
    R = ROT[rot]
    Xr = X if R is None else X @ R; Trr = Tr if R is None else Tr @ R
    base = 0
    if resid:
        Cr = CEN if R is None else CEN @ R; Xr = Xr - Cr; base = Cr
        Trr = Xr  # residual ranges trained on the encoded residuals themselves (FAISS trains on a sample of its own residuals)
    q = faiss.ScalarQuantizer(d, getattr(faiss.ScalarQuantizer, qtype))
    q.rangestat = getattr(faiss.ScalarQuantizer, 'RS_' + rs); q.rangestat_arg = arg
    q.train(np.ascontiguousarray(Trr[:200000]))
    codes = q.compute_codes(np.ascontiguousarray(Xr)); dec = q.decode(codes) + base
    if R is not None: dec = dec @ R.T
    return dec.astype(np.float32), q.code_size, q, codes
OUT = '/tmp/w/out/' + ('small_' if SMALL else '')
def log(name, rec):
    with open(OUT + name + '.jsonl', 'a') as f: f.write(json.dumps(rec) + '\n')
    print(json.dumps(rec), flush=True)
stage = sys.argv[1]
if stage == 'bound':
    b0 = None
    QTS = ['QT_8bit', 'QT_6bit', 'QT_4bit']
    RS = [('minmax', 0.0), ('quantiles', 0.001), ('quantiles', 0.005), ('quantiles', 0.01), ('meanstd', 3.0), ('meanstd', 3.5), ('meanstd', 4.0), ('meanstd', 4.5), ('optim', 0.0)]
    cands = [(qt, rs, a, res, rot) for qt in QTS for (rs, a) in RS for res in (False, True) for rot in ('none', 'rand', 'pca')]
    cands = [('QT_8bit', 'minmax', 0.0, False, 'none')] + cands
    cands += [(qt, 'minmax', 0.0, res, rot) for qt in ('QT_8bit_eden', 'QT_7bit_eden', 'QT_6bit_eden', 'QT_5bit_eden', 'QT_4bit_eden', 'QT_8bit_tqmse', 'QT_4bit_tqmse', 'QT_5bit_tq', 'QT_4bit_tq', 'QT_8bit_uniform', 'QT_4bit_uniform') for res in (False, True) for rot in ('none', 'rand', 'pca')]
    for c in cands:
        try:
            t = time.time(); dec, cs, _, _ = sq(c[0], c[1], c[2], c[3], c[4]); b = bound(dec)
        except Exception as e:
            log('bound', {'cand': c, 'error': str(e)[:200]}); continue
        if b0 is None: b0 = b
        log('bound', {'cand': c, 'bytes': cs, 'mse': b, 'ratio_vs_sq8_today': b / b0, 'sec': round(time.time() - t, 1)})
def own_decode(q, c, bits):
    tr = faiss.vector_to_array(q.trained); vmin, vdiff = tr[:d], tr[d:2 * d]; L = (1 << bits) - 1
    return vmin + (c + 0.5) / L * vdiff
def smart_encode(qtype, bits, rot='none', resid=False, loss='cov', eta=4.0, sweeps=3, X=U, rs='minmax', arg=0.0):
    """B: same FAISS decoder, codes chosen by coordinate descent on a score-error loss."""
    dec0, cs, q, codes = sq(qtype, rs, arg, resid, rot, X)
    R = ROT[rot]
    Xr = X if R is None else X @ R
    base = 0
    if resid:
        base = CEN if R is None else CEN @ R; Xr = Xr - base
    tr = faiss.vector_to_array(q.trained); vmin, vdiff = tr[:d], tr[d:2 * d]; L = (1 << bits) - 1
    c = np.clip(np.floor((Xr - vmin) / vdiff * L), 0, L)          # FAISS's own rounding (floor of x*L)
    assert np.allclose(own_decode(q, c, bits), q.decode(codes), atol=1e-6), 'decode formula'
    e = own_decode(q, c, bits) - Xr; step = vdiff / L
    Qd = Q[fit] if R is None else Q[fit] @ R
    if loss == 'cov':
        C = (Qd.T @ Qd) / len(Qd)
        G = e @ C
        for sw in range(sweeps):
            for j in np.random.default_rng(sw).permutation(d):
                best = np.zeros(len(Xr)); bd = np.zeros(len(Xr))
                for sgn in (-1.0, 1.0):
                    dl = sgn * step[j]; ok = (c[:, j] + sgn >= 0) & (c[:, j] + sgn <= L)
                    gain = 2 * dl * G[:, j] + dl * dl * C[j, j]
                    m = ok & (gain < best); best[m] = gain[m]; bd[m] = sgn
                ch = bd != 0
                if ch.any():
                    c[ch, j] += bd[ch]; e[ch, j] += bd[ch] * step[j]; G[ch] += np.outer(bd[ch] * step[j], C[j])
    else:   # anisotropic: ||e||^2 + (eta-1) (u.e)^2, u = x/|x| of the full vector
        Xf = X if R is None else X @ R
        u = Xf / np.linalg.norm(Xf, axis=1, keepdims=True); h = (u * e).sum(1)
        for sw in range(sweeps):
            for j in np.random.default_rng(sw).permutation(d):
                best = np.zeros(len(Xr)); bd = np.zeros(len(Xr))
                for sgn in (-1.0, 1.0):
                    dl = sgn * step[j]; ok = (c[:, j] + sgn >= 0) & (c[:, j] + sgn <= L)
                    gain = 2 * dl * e[:, j] + dl * dl + (eta - 1) * ((h + dl * u[:, j]) ** 2 - h ** 2)
                    m = ok & (gain < best); best[m] = gain[m]; bd[m] = sgn
                ch = bd != 0
                if ch.any():
                    c[ch, j] += bd[ch]; e[ch, j] += bd[ch] * step[j]; h[ch] += bd[ch] * step[j] * u[ch, j]
    dec = own_decode(q, c, bits)
    fc = q.compute_codes(np.ascontiguousarray(dec.astype(np.float32)))      # pack with FAISS: the bin centres round-trip
    assert np.allclose(q.decode(fc), dec, atol=1e-5), 'FAISS round trip'
    dec = q.decode(fc) + base
    if R is not None: dec = dec @ R.T
    return dec.astype(np.float32), cs
if stage == 'encB':
    b0 = bound(sq('QT_8bit')[0])
    C8 = [('QT_8bit', 8, rot, res, 'cov', 0) for rot in ('none', 'rand') for res in (False, True)] + [('QT_8bit', 8, 'rand', True, 'aniso', 4.0), ('QT_8bit', 8, 'none', False, 'aniso', 4.0)]
    C6 = [('QT_6bit', 6, 'rand', True, 'cov', 0), ('QT_6bit', 6, 'rand', False, 'cov', 0), ('QT_6bit', 6, 'rand', True, 'aniso', 4.0)]
    for c in C8 + C6:
        t = time.time(); dec, cs = smart_encode(*c); b = bound(dec)
        log('encB', {'cand': list(c), 'bytes': cs, 'mse': b, 'ratio_vs_sq8_today': b / b0, 'sec': round(time.time() - t, 1)})
QTB = {8: 'QT_8bit', 6: 'QT_6bit', 4: 'QT_4bit'}
LASTCODES = []
def mixed(budget_bytes, rot='pca', smart=True, sweeps=3, X=U, Tr=None, resid=False, inner_rand=False, sizes=None):
    """C: after a rotation, each dimension its own FAISS width (8/6/4), dims grouped into side-by-side FAISS SQs."""
    Tr = T if Tr is None else Tr
    R = ROT[rot]; Xr = X @ R; Trr = Tr @ R
    if resid: Xr = (X - CEN) @ R; Trr = Xr
    Qf = Q[fit] @ R; C = (Qf.T @ Qf) / len(Qf)
    rngd = Trr.max(0) - Trr.min(0)
    bits = np.full(d, 4); budget = budget_bytes * 8 - 4 * d
    err = lambda b: C.diagonal() * (rngd / ((1 << b) - 1)) ** 2
    while budget >= 2:
        nb = np.minimum(bits + 2, 8); gain = np.where(bits < 8, err(bits) - err(nb), -1)
        j = int(np.argmax(gain))
        if gain[j] <= 0: break
        bits[j] += 2; budget -= 2
    if sizes:   # fixed group sizes (multiples of 16 for FAISS's SIMD scan): the most important dims get 8 bits
        imp = C.diagonal() * rngd ** 2; order = np.argsort(-imp); bits = np.full(d, 4)
        bits[order[:sizes[0]]] = 8; bits[order[sizes[0]:sizes[0] + sizes[1]]] = 6
    groups = [(b, np.where(bits == b)[0]) for b in (8, 6, 4) if (bits == b).any()]
    if inner_rand:   # PCA decides the widths, then a seeded random rotation inside each width group spreads outliers
        P = np.eye(d, dtype=np.float32)
        for gi, (b, dims) in enumerate(groups):
            qm, rr = np.linalg.qr(np.random.default_rng(100 + gi).standard_normal((len(dims), len(dims))))
            P[np.ix_(dims, dims)] = (qm * np.sign(np.diag(rr))).astype(np.float32)
        R = R @ P; Xr = Xr @ P; Trr = Trr @ P; Qf = Qf @ P; C = (Qf.T @ Qf) / len(Qf)
    vmin = np.zeros(d); vdiff = np.zeros(d); L = np.zeros(d); qs = []
    for b, dims in groups:
        q = faiss.ScalarQuantizer(len(dims), getattr(faiss.ScalarQuantizer, QTB[b])); q.train(np.ascontiguousarray(Trr[:, dims]))
        tr = faiss.vector_to_array(q.trained); vmin[dims] = tr[:len(dims)]; vdiff[dims] = tr[len(dims):]; L[dims] = (1 << b) - 1; qs.append((q, dims))
    c = np.clip(np.floor((Xr - vmin) / vdiff * L), 0, L); dec = lambda c: vmin + (c + 0.5) / L * vdiff
    if smart:
        e = dec(c) - Xr; G = e @ C; step = vdiff / L
        for sw in range(sweeps):
            for j in np.random.default_rng(sw).permutation(d):
                best = np.zeros(len(Xr)); bd = np.zeros(len(Xr))
                for sgn in (-1.0, 1.0):
                    dl = sgn * step[j]; ok = (c[:, j] + sgn >= 0) & (c[:, j] + sgn <= L[j])
                    gain = 2 * dl * G[:, j] + dl * dl * C[j, j]
                    m = ok & (gain < best); best[m] = gain[m]; bd[m] = sgn
                ch = bd != 0
                if ch.any():
                    c[ch, j] += bd[ch]; G[ch] += np.outer(bd[ch] * step[j], C[j])
    out = np.zeros_like(Xr); nbytes = 0
    for q, dims in qs:   # FAISS packs and decodes every group
        fc = q.compute_codes(np.ascontiguousarray(dec(c)[:, dims].astype(np.float32))); out[:, dims] = q.decode(fc); nbytes += q.code_size; LASTCODES.append(fc.reshape(len(X), -1))
    return (out @ R.T + (CEN if resid else 0)).astype(np.float32), nbytes, {int(b): int((bits == b).sum()) for b in (8, 6, 4)}
if stage == 'mixed':
    b0 = bound(sq('QT_8bit')[0])
    for B in (160, 176, 192, 200, 208, 224, 240):
        for smart in (False, True):
            for rot in ('pca', 'rand'):
                t = time.time(); dec, nb, split = mixed(B, rot, smart); b = bound(dec)
                log('mixed', {'cand': ['mixed', B, rot, smart], 'split': split, 'bytes': nb, 'mse': b, 'ratio_vs_sq8_today': b / b0, 'sec': round(time.time() - t, 1)})
def summarize(r, ref=None, mask=None):
    """r: {k: per-query recall}; ref: same for the reference code (paired difference with a 95% interval)."""
    out = {}
    m = np.ones(len(Q), bool) if mask is None else mask
    for k in (10, 50, 80):
        v = r[k][m]; o = {'mean': round(float(v.mean()), 4)}
        if k == 10:
            s = np.sort(v); o['worst1pct_mean'] = round(float(s[:max(1, len(s) // 100)].mean()), 4)
        if ref is not None:
            dd = v - ref[k][m]; o['diff'] = round(float(dd.mean()), 4); o['ci95'] = round(float(1.96 * dd.std(ddof=1) / np.sqrt(len(dd))), 4)
        out[k] = o
    return out
def full_report(name, dec, nbytes, ref=None, extra=None):
    r = recalls(dec)
    rec = {'cand': name, 'bytes': nbytes, 'mse_dev': bound(dec)}
    for sp, m in (('test_all', test), ('test_inside', test & inside), ('dev_all', dev)):
        rec[sp] = summarize(r, ref, m)
    for kd in ('quote', 'heading', 'question'):
        rec['test_' + kd] = summarize(r, ref, test & (kinds == kd))
    if extra: rec.update(extra)
    log('recall', rec); return r
# filtered search: a filter keeps 3% of the universe's windows (hash of the id) — truth and candidates both restricted
FM = (np.load(S + 'u_ids.npy')[::60] if SMALL else np.load(S + 'u_ids.npy')) % 33 == 0
truthF = None
def filtered(dec):
    global truthF
    idx = np.where(FM)[0]
    if truthF is None: truthF = topk(Q[test], U[idx], 10)
    g = topk(Q[test], dec[idx], 10)
    return round(float(np.mean([len(np.intersect1d(truthF[i], g[i])) / 10 for i in range(len(g))])), 4)
if stage == 'recall':
    sel_c = json.loads(sys.argv[2])   # list of candidate specs
    dec0 = sq('QT_8bit')[0]; ref = recalls(dec0)
    full_report(['SQ8 today'], dec0, 256, None, {'filtered3pct_r10': filtered(dec0)})
    # f32 itself as a sanity line (must be 1.0)
    for c in sel_c:
        if c[0] == 'sq': dec, nb = sq(*c[1:])[:2]
        elif c[0] == 'B': dec, nb = smart_encode(*c[1:])
        elif c[0] == 'mixed': dec, nb, _ = mixed(*c[1:])
        elif c[0] == 'mixedIR': dec, nb, _ = mixed(c[1], 'pca', True, inner_rand=True, sizes=tuple(c[2]) if len(c) > 2 else None)
        full_report(c, dec, nb, ref, {'filtered3pct_r10': filtered(dec)})
if stage == 'rabitq':
    dec0 = sq('QT_8bit')[0]; ref = recalls(dec0)
    for nb in (4, 5, 6, 7, 8):
        for qb in (8,):
            try:
                ix = faiss.IndexRaBitQ(d, faiss.METRIC_INNER_PRODUCT, nb); ix.qb = qb
                ix.train(np.ascontiguousarray(T)); ix.add(U)
                Dd, I = ix.search(Q, K)
                r = {k: np.array([len(np.intersect1d(truth[i, :k], I[i, :k])) / k for i in range(len(Q))]) for k in (10, 50, 80)}
                rec = {'cand': ['rabitq', nb, 'qb', qb], 'bytes': ix.code_size}
                for sp, m in (('test_all', test), ('test_inside', test & inside)): rec[sp] = summarize(r, ref, m)
                log('rabitq', rec)
            except Exception as e:
                log('rabitq', {'cand': ['rabitq', nb, qb], 'error': str(e)[:200]})
if stage == 'speed':
    faiss.omp_set_num_threads(1)
    for qt in ('QT_8bit', 'QT_6bit', 'QT_4bit'):
        ix = faiss.IndexScalarQuantizer(d, getattr(faiss.ScalarQuantizer, qt), faiss.METRIC_INNER_PRODUCT); ix.train(np.ascontiguousarray(T)); ix.add(U)
        qq = Q[test][:300]; ix.search(qq[:20], 80); ts = []
        for rep in range(5):
            t = time.time(); ix.search(qq, 80); ts.append((time.time() - t) * 1000 / len(qq))
        log('speed2', {'qtype': qt, 'bytes': ix.code_size, 'opt': faiss.get_compile_options(), 'ms_per_query_95810_codes_runs': [round(x, 3) for x in ts], 'median': round(float(np.median(ts)), 3)})
if stage == 'zstd':
    import zstandard
    z = zstandard.ZstdCompressor(level=10)
    def zs(codes):
        b = np.ascontiguousarray(codes).tobytes(); return len(z.compress(b)) / len(b)
    for c in (('QT_8bit', 'minmax', 0.0, False, 'none'), ('QT_8bit', 'minmax', 0.0, False, 'rand'), ('QT_6bit', 'minmax', 0.0, False, 'rand'), ('QT_4bit', 'minmax', 0.0, False, 'rand')):
        _, cs, q, codes = sq(*c)
        # per list, transposed (A1 of size-vectors2) as well
        tr = np.concatenate([codes[ulist == l].T.ravel() for l in sel]) if cs == 256 else None
        log('zstd', {'cand': c, 'bytes': cs, 'zstd10_ratio': round(zs(codes), 4), 'zstd10_ratio_transposed_per_list': None if tr is None else round(zs(tr), 4)})
    dec, cs = smart_encode('QT_8bit', 8, 'rand', False, 'cov', 0)
    q = sq('QT_8bit', 'minmax', 0.0, False, 'rand')[2]; codes = q.compute_codes(np.ascontiguousarray((dec @ ROT['rand']).astype(np.float32)))
    log('zstd', {'cand': ['B', 'QT_8bit', 'rand', 'cov'], 'bytes': 256, 'zstd10_ratio': round(zs(codes), 4)})
if stage == 'filt2':
    idx = np.where(FM)[0]; tF = topk(Q[test], U[idx], 80)
    def fr(dec):
        g = topk(Q[test], dec[idx], 80)
        return {k: np.array([len(np.intersect1d(tF[i, :k], g[i, :k])) / k for i in range(len(g))]) for k in (10, 80)}
    r0 = fr(sq('QT_8bit')[0])
    for c in (['B', 'QT_8bit', 8, 'rand', False, 'cov', 0], ['sq', 'QT_8bit', 'minmax', 0.0, False, 'rand'], ['mixed', 232, 'pca', True], ['mixed', 240, 'pca', True], ['mixed', 224, 'pca', True]):
        if c[0] == 'sq': dec = sq(*c[1:])[0]
        elif c[0] == 'B': dec = smart_encode(*c[1:])[0]
        else: dec = mixed(*c[1:])[0]
        r = fr(dec); rec = {'cand': c, 'filter_windows': int(len(idx))}
        for k in (10, 80):
            dd = r[k] - r0[k]; rec[k] = {'today': round(float(r0[k].mean()), 4), 'cand': round(float(r[k].mean()), 4), 'diff': round(float(dd.mean()), 4), 'ci95': round(float(1.96 * dd.std(ddof=1) / np.sqrt(len(dd))), 4)}
        log('filt2', rec)
if stage == 'mixedPR':
    b0 = bound(sq('QT_8bit')[0]); ref = recalls(sq('QT_8bit')[0])
    idx = np.where(FM)[0]; tF = topk(Q, U[idx], 80); d0 = sq('QT_8bit')[0]; g0 = topk(Q, d0[idx], 80)
    f0 = np.array([len(np.intersect1d(tF[i, :10], g0[i, :10])) / 10 for i in range(len(Q))])
    for B in [int(x) for x in (sys.argv[2] if len(sys.argv) > 2 else '224,232,240').split(',')]:
        dec, nb, split = mixed(B, 'pca', True, inner_rand=True); b = bound(dec); r = recalls(dec)
        g = topk(Q, dec[idx], 80); f = np.array([len(np.intersect1d(tF[i, :10], g[i, :10])) / 10 for i in range(len(Q))])
        rec = {'cand': ['mixed', B, 'pca+inner-rand', True], 'split': split, 'bytes': nb, 'ratio_vs_sq8_today': b / b0}
        for sp, m in (('dev', dev), ('test', test)):
            rec[sp] = {k: [round(float((r[k][m] - ref[k][m]).mean()), 4), round(float(1.96 * (r[k][m] - ref[k][m]).std(ddof=1) / np.sqrt(m.sum())), 4)] for k in (10, 50, 80)}
            ff = f[m] - f0[m]; rec[sp]['filt10'] = [round(float(ff.mean()), 4), round(float(1.96 * ff.std(ddof=1) / np.sqrt(m.sum())), 4)]
        log('mixedPR', rec)
if stage == 'speed3':
    # scan cost of the mixed layout = its width groups scanned one after another (FAISS IndexScalarQuantizer per group), 1 thread, median of 5
    faiss.omp_set_num_threads(1); qq = np.ascontiguousarray(Q[test][:300])
    def tm(qt, dims):
        ix = faiss.IndexScalarQuantizer(len(dims), getattr(faiss.ScalarQuantizer, qt), faiss.METRIC_INNER_PRODUCT)
        ix.train(np.ascontiguousarray(T[:, dims])); ix.add(np.ascontiguousarray(U[:, dims])); q = np.ascontiguousarray(qq[:, dims]); ix.search(q[:20], 80); ts = []
        for rep in range(5):
            t = time.time(); ix.search(q, 80); ts.append((time.time() - t) * 1000 / len(q))
        return float(np.median(ts))
    full = {qt: tm(qt, np.arange(d)) for qt in ('QT_8bit', 'QT_6bit', 'QT_4bit')}
    log('speed3', {'layout': 'single', 'ms_per_query_95810_codes': {k: round(v, 3) for k, v in full.items()}})
    for split in ({8: 128, 6: 128, 4: 0}, {8: 144, 6: 96, 4: 16}, {8: 112, 6: 128, 4: 16}, {8: 128, 6: 96, 4: 32}):
        tot = 0; parts = {}; s0 = 0
        for b, n in split.items():
            if n: parts[b] = round(tm(QTB[b], np.arange(s0, s0 + n)), 3); tot += parts[b]; s0 += n
        log('speed3', {'layout': split, 'groups_ms': parts, 'sum_ms': round(tot, 3), 'vs_sq8': round(tot / full['QT_8bit'], 2)})
if stage == 'zstdM':
    import zstandard
    z = zstandard.ZstdCompressor(level=10)
    for B in (224, 216):
        LASTCODES.clear(); mixed(B, 'pca', True, inner_rand=True)
        rows = np.concatenate(LASTCODES, 1); b = rows.tobytes()
        per_list = b''.join(np.concatenate([g[ulist == l].T.ravel() for g in LASTCODES]).tobytes() for l in sel)
        log('zstd', {'cand': ['mixedIR', B], 'bytes': rows.shape[1], 'zstd10_ratio': round(len(z.compress(b)) / len(b), 4), 'zstd10_ratio_groups_transposed_per_list': round(len(z.compress(per_list)) / len(per_list), 4)})
if stage == 'speed5':
    faiss.omp_set_num_threads(1); qq = np.ascontiguousarray(Q[test][:300])
    layouts = {'SQ8 256': [(8, 256)], '8x128+6x128 (224 B)': [(8, 128), (6, 128)], '8x144+6x96+4x16 (224 B)': [(8, 144), (6, 96), (4, 16)], '8x112+6x128+4x16 (216 B)': [(8, 112), (6, 128), (4, 16)]}
    idxs = {}
    for name, groups in layouts.items():
        s0 = 0; parts = []
        for b, n in groups:
            dims = np.arange(s0, s0 + n); s0 += n
            ix = faiss.IndexScalarQuantizer(n, getattr(faiss.ScalarQuantizer, QTB[b]), faiss.METRIC_INNER_PRODUCT)
            ix.train(np.ascontiguousarray(T[:, dims])); ix.add(np.ascontiguousarray(U[:, dims])); parts.append((ix, np.ascontiguousarray(qq[:, dims])))
        idxs[name] = parts
    for lvname in ('SIMDLevel_AVX512', 'SIMDLevel_AVX2', 'SIMDLevel_NONE'):
        faiss.SIMDConfig.set_level(getattr(faiss, lvname))
        res = {n: [] for n in layouts}
        for rep in range(7):
            for name, parts in idxs.items():
                t = time.time()
                for ix, q in parts: ix.search(q, 80)
                res[name].append((time.time() - t) * 1000 / len(qq))
        med = {n: round(float(np.median(v)), 3) for n, v in res.items()}
        log('speed5', {'simd': faiss.SIMDConfig.get_level_name(), 'ms_per_query_scan_95810_codes_median7': med, 'vs_sq8': {n: round(v / med['SQ8 256'], 2) for n, v in med.items()}})
