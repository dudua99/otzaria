"""order-0 entropy bounds of the A2 residual on a list sample: per (list,dim) vs per list (all dims mixed). python3 -I entropy.py base STRIDE"""
import sys, struct, mmap, numpy as np, json
src, stride = sys.argv[1], int(sys.argv[2])
fh = open(src,'rb'); m = mmap.mmap(fh.fileno(), 0, access=mmap.ACCESS_READ)
il = m.find(b'ilar'); nl, cs = struct.unpack_from('<QQ', m, il+4)
sizes = np.frombuffer(m, '<u8', nl, il+32).astype(np.int64); offs = il+32+8*nl + np.concatenate([[0], np.cumsum(sizes*(cs+8))[:-1]])
def H(counts):
    c = counts[counts>0].astype(np.float64); n = c.sum(); return float(-(c*np.log2(c/n)).sum())
tot=0; hdim=0; hlist=0; hglob=np.zeros(256,np.int64)
for l in range(0, nl, stride):
    n=int(sizes[l]); c=np.frombuffer(m,np.uint8,n*cs,int(offs[l])).reshape(n,cs)
    md=np.median(c,axis=0).astype(np.uint8); r=((c.astype(np.int16)-md)&255).astype(np.uint8)
    tot+=n*cs
    hl=np.bincount(r.ravel(),minlength=256); hlist+=H(hl); hglob+=hl
    for d in range(cs): hdim+=H(np.bincount(r[:,d],minlength=256))
print(json.dumps({"bytes":tot,"per_list_dim_bound_ratio":round(hdim/8/tot,4),"per_list_mixed_bound_ratio":round(hlist/8/tot,4),"global_bound_ratio":round(H(hglob)/8/tot,4)}))
