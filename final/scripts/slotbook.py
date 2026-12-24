"""slot -> book index (keys.olk table order) for every slot of the base, file order. Writes slot_book.u16, slot_ord.u32.
python3 -I slotbook.py base.ivf.faiss keys.olk OUTDIR"""
import sys, struct, mmap, numpy as np
src, keyf, out = sys.argv[1:4]
fh = open(src,'rb'); m = mmap.mmap(fh.fileno(), 0, access=mmap.ACCESS_READ)
il = m.find(b'ilar'); nl, cs = struct.unpack_from('<QQ', m, il+4)
sizes = np.frombuffer(m, '<u8', nl, il+32).astype(np.int64); pos = il+32+8*nl
b = open(keyf,'rb').read()
table, _l, windows = struct.unpack_from('<QQQ', b, len(b)-64); books = struct.unpack_from('<I', b, len(b)-40)[0]
keys = np.empty(windows, np.int64); bookof = np.empty(windows, np.uint16); at = 0
for i in range(books):
    _bid, off, _nl, nw, _r = struct.unpack_from('<qQIII', b, table+32*i)
    keys[at:at+nw] = np.frombuffer(b, '<i8', nw, off); bookof[at:at+nw] = i; at += nw
order = np.argsort(keys, kind='stable'); sk = keys[order]
first = np.ones(len(sk), bool); first[1:] = sk[1:] != sk[:-1]; sk, ford = sk[first], order[first]
sb = np.empty(int(sizes.sum()), np.uint16); so = np.empty(int(sizes.sum()), np.uint32); at = 0
for l in range(nl):
    n = int(sizes[l]); pos += n*cs
    ids = np.frombuffer(m, '<i8', n, pos); pos += n*8
    p = np.searchsorted(sk, ids); assert (sk[p] == ids).all()
    o = ford[p]; sb[at:at+n] = bookof[o]; so[at:at+n] = o; at += n
sb.tofile(f'{out}/slot_book.u16'); so.tofile(f'{out}/slot_ord.u32')
cnt = np.bincount(sb, minlength=books); np.save(f'{out}/book_codes.npy', cnt)
print('books', books, 'slots', at, 'codes per book min/median/max', cnt.min(), int(np.median(cnt)), cnt.max())
