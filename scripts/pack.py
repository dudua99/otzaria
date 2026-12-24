"""size-vectors2 round trip.
pack:   python3 -I pack.py pack S_DIR OUT_DIR       (zstd: hdr -19, med -19, a2t -10, i1 -19)
unpack: python3 -I pack.py unpack OUT_DIR keys.olk RESULT.ivf.faiss
unpack streams one list at a time (codes = residual + median, transposed back; ids = keys.olk[ordinal]),
prints the SHA-256 of what it wrote, seconds and peak RSS."""
import sys, os, struct, hashlib, time, resource, numpy as np, zstandard as z

def pack(sd, od):
    os.makedirs(od, exist_ok=True)
    for name, lvl in (('hdr', 19), ('med', 19), ('a2t', 10), ('i1', 19)):
        p = z.ZstdCompressionParameters.from_level(lvl, threads=4)
        with open(f'{sd}/{name}.bin', 'rb') as i, open(f'{od}/{name}.zst', 'wb') as o:
            z.ZstdCompressor(compression_params=p).copy_stream(i, o, read_size=1 << 24, write_size=1 << 24)
        print(name, os.path.getsize(f'{od}/{name}.zst'))

def varint_decode(buf):
    a = np.frombuffer(buf, np.uint8)
    ends = np.flatnonzero(a < 0x80)
    starts = np.concatenate([[0], ends[:-1] + 1])
    v = np.zeros(len(ends), np.uint64); shift = 0
    ln = ends - starts + 1
    for k in range(int(ln.max())):
        sel = ln > k
        v[sel] |= (a[starts[sel] + k] & 0x7f).astype(np.uint64) << np.uint64(7 * k)
    return v

def unpack(od, keyf, outp):
    t = time.time(); d = z.ZstdDecompressor()
    rdall = lambda f: d.stream_reader(open(f, 'rb')).read()
    hdr = rdall(f'{od}/hdr.zst')
    med = np.frombuffer(rdall(f'{od}/med.zst'), np.uint8)
    il = hdr.find(b'ilar'); nl, cs = struct.unpack_from('<QQ', hdr, il + 4)
    sizes = np.frombuffer(hdr, '<u8', nl, il + 32).astype(np.int64)
    med = med.reshape(nl, cs)
    b = open(keyf, 'rb').read()
    table, _l, windows = struct.unpack_from('<QQQ', b, len(b) - 64)
    books = struct.unpack_from('<I', b, len(b) - 40)[0]
    keys = np.empty(windows, np.int64); at = 0
    for i in range(books):
        _bid, off, _nl, nw, _r = struct.unpack_from('<qQIII', b, table + 32 * i)
        keys[at:at + nw] = np.frombuffer(b, '<i8', nw, off); at += nw
    del b
    zz = varint_decode(rdall(f'{od}/i1.zst'))
    dl = (zz >> np.uint64(1)).astype(np.int64) ^ -(zz & np.uint64(1)).astype(np.int64)
    del zz
    h = hashlib.sha256(); h.update(hdr)
    rd = d.stream_reader(open(f'{od}/a2t.zst', 'rb'), read_size=1 << 20)
    with open(outp, 'wb') as o:
        o.write(hdr); at = 0
        for l in range(nl):
            n = int(sizes[l]); need = n * cs; parts = []
            while need:
                c = rd.read(need); parts.append(c); need -= len(c)
            r = np.frombuffer(b''.join(parts), np.uint8).reshape(cs, n)
            codes = (r.T + med[l]).tobytes()  # uint8 wraps mod 256
            ids = keys[np.cumsum(dl[at:at + n])].tobytes(); at += n
            h.update(codes); h.update(ids); o.write(codes); o.write(ids)
    print('sha256', h.hexdigest(), 'seconds', round(time.time() - t, 1),
          'peakRSS_MB', resource.getrusage(resource.RUSAGE_SELF).ru_maxrss // 1024)

def unpack_stream(od, keyf, outp):
    """Same output, streaming: keys.olk read through mmap (no key table in RAM), ids decoded per batch of lists."""
    import mmap
    t = time.time(); d = z.ZstdDecompressor()
    rdall = lambda f: d.stream_reader(open(f, 'rb')).read()
    hdr = rdall(f'{od}/hdr.zst'); med = np.frombuffer(rdall(f'{od}/med.zst'), np.uint8)
    il = hdr.find(b'ilar'); nl, cs = struct.unpack_from('<QQ', hdr, il + 4)
    sizes = np.frombuffer(hdr, '<u8', nl, il + 32).astype(np.int64); med = med.reshape(nl, cs)
    kf = open(keyf, 'rb'); km = mmap.mmap(kf.fileno(), 0, access=mmap.ACCESS_READ)
    table, _l, windows = struct.unpack_from('<QQQ', km, len(km) - 64)
    books = struct.unpack_from('<I', km, len(km) - 40)[0]
    ent = np.frombuffer(km, np.dtype([('bid', '<i8'), ('off', '<u8'), ('nl', '<u4'), ('nw', '<u4'), ('rel', '<u4'), ('pad', '<u4')]), books, table)
    boff = ent['off'].astype(np.int64); cum = np.concatenate([[0], np.cumsum(ent['nw'].astype(np.int64))])
    kb = np.frombuffer(km, np.uint8)
    i1 = rdall(f'{od}/i1.zst'); a = np.frombuffer(i1, np.uint8); cur = 0; prev = 0
    h = hashlib.sha256(); h.update(hdr)
    rd = d.stream_reader(open(f'{od}/a2t.zst', 'rb'), read_size=1 << 20)
    B = 64
    with open(outp, 'wb') as o:
        o.write(hdr)
        for l0 in range(0, nl, B):
            ns = sizes[l0:l0 + B]; N = int(ns.sum())
            seg = a[cur:cur + 10 * N]; ends = np.flatnonzero(seg < 0x80)[:N]
            starts = np.concatenate([[0], ends[:-1] + 1]); ln = ends - starts + 1
            v = np.zeros(N, np.uint64)
            for k in range(int(ln.max())):
                sel = ln > k
                v[sel] |= (seg[starts[sel] + k] & 0x7f).astype(np.uint64) << np.uint64(7 * k)
            cur += int(ends[-1]) + 1
            dl = (v >> np.uint64(1)).astype(np.int64) ^ -(v & np.uint64(1)).astype(np.int64)
            at = 0
            for j, n in enumerate(ns.tolist()):
                need = n * cs; parts = []
                while need:
                    c = rd.read(need); parts.append(c); need -= len(c)
                r = np.frombuffer(b''.join(parts), np.uint8).reshape(cs, n)
                codes = (r.T + med[l0 + j]).tobytes()
                ords = np.cumsum(dl[at:at + n]); at += n  # delta restarts at 0 in every list
                bk = np.searchsorted(cum, ords, 'right') - 1
                addr = boff[bk] + 8 * (ords - cum[bk])
                ids = kb[addr[:, None] + np.arange(8)].tobytes()
                h.update(codes); h.update(ids); o.write(codes); o.write(ids)
    print('sha256', h.hexdigest(), 'seconds', round(time.time() - t, 1),
          'peakRSS_MB', resource.getrusage(resource.RUSAGE_SELF).ru_maxrss // 1024)

if sys.argv[1] == 'unpack2': unpack_stream(*sys.argv[2:5])
elif sys.argv[1] == 'pack': pack(sys.argv[2], sys.argv[3])
else: unpack(*sys.argv[2:5])
