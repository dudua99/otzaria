"""size-vectors2: split the real keyed IVF base into streams (lossless), write them to OUT dir.
python3 -I streams.py base.ivf.faiss keys.olk OUT
Streams: hdr.bin (bytes before the first list), med.bin (nlist x d per-list per-dimension median, uint8),
a2t.bin (per list: (codes - median) mod 256, transposed dimension-major), a1t.bin (codes transposed, no median),
ids.bin (raw int64 ids, file order), i1.bin (ids as ordinals of their key in keys.olk table order, delta per list,
zigzag LEB128 varint)."""
import sys, os, struct, mmap, numpy as np
src, keyf, out = sys.argv[1:4]
os.makedirs(out, exist_ok=True)
f = open(src, 'rb'); m = mmap.mmap(f.fileno(), 0, access=mmap.ACCESS_READ)
il = m.find(b'ilar'); assert m[:4] == b'IwSq'
nl, cs = struct.unpack_from('<QQ', m, il + 4); assert m[il+20:il+24] == b'full'
cnt = struct.unpack_from('<Q', m, il + 24)[0]; assert cnt == nl
sizes = np.frombuffer(m, '<u8', nl, il + 32).astype(np.int64)
ds = il + 32 + 8 * nl
assert ds + int(sizes.sum()) * (cs + 8) == len(m)
open(f'{out}/hdr.bin', 'wb').write(m[:ds])
# key ordinals
b = open(keyf, 'rb').read()
table, _lines, windows = struct.unpack_from('<QQQ', b, len(b) - 64)
books = struct.unpack_from('<I', b, len(b) - 40)[0]
keys = np.empty(windows, np.uint64); at = 0
for i in range(books):
    _bid, off, _nl, nw, _rel = struct.unpack_from('<qQIII', b, table + 32 * i)
    keys[at:at + nw] = np.frombuffer(b, '<u8', nw, off); at += nw
assert at == windows
keys = keys.view(np.int64)
order = np.argsort(keys, kind='stable'); sk = keys[order]
first = np.ones(len(sk), bool); first[1:] = sk[1:] != sk[:-1]
sk, ford = sk[first], order[first]
print('windows', windows, 'distinct keys', len(sk))
med = open(f'{out}/med.bin', 'wb'); a2 = open(f'{out}/a2t.bin', 'wb'); a1 = open(f'{out}/a1t.bin', 'wb')
idsf = open(f'{out}/ids.bin', 'wb'); i1 = open(f'{out}/i1.bin', 'wb')
pos = ds; mono = 0; notfound = 0; i1n = 0
for l in range(nl):
    n = int(sizes[l])
    c = np.frombuffer(m, np.uint8, n * cs, pos).reshape(n, cs); pos += n * cs
    ids = np.frombuffer(m, '<i8', n, pos); pos += n * 8
    md = np.median(c, axis=0).astype(np.uint8)
    med.write(md.tobytes())
    a1.write(np.ascontiguousarray(c.T).tobytes())
    a2.write(np.ascontiguousarray(((c.astype(np.int16) - md) & 255).astype(np.uint8).T).tobytes())
    idsf.write(ids.tobytes())
    p = np.searchsorted(sk, ids); p = np.minimum(p, len(sk) - 1)
    ok = sk[p] == ids; notfound += int((~ok).sum())
    o = ford[p].astype(np.int64)
    dl = np.diff(np.concatenate([[0], o])); mono += int((dl[1:] > 0).all())
    zz = ((dl << 1) ^ (dl >> 63)).astype(np.uint64)
    buf = bytearray()
    for v in zz.tolist():
        while v >= 0x80: buf.append((v & 0x7f) | 0x80); v >>= 7
        buf.append(v)
    i1.write(buf); i1n += len(buf)
for x in (med, a2, a1, idsf, i1): x.close()
print('lists', nl, 'monotonic', mono, 'ids not in keyfile', notfound, 'i1 bytes', i1n)
