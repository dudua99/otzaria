import faiss, numpy as np, json
ix=faiss.read_index('dl/base.ivf.faiss', faiss.IO_FLAG_MMAP_IFC)
I=np.load('s/qprobe.npy'); sz=np.load('s/sizes.npy')
top1=np.bincount(I[:,0],minlength=4096); top8=np.bincount(I[:,:8].ravel(),minlength=4096)
sel=np.argsort(-(top1*8+top8))[:30]; np.save('s/sel.npy',sel)
il=ix.invlists; ids=[]; lst=[]; codes=[]
for l in sel:
    n=il.list_size(int(l))
    ids.append(faiss.rev_swig_ptr(il.get_ids(int(l)),n).copy()); lst.append(np.full(n,l))
    codes.append(faiss.rev_swig_ptr(il.get_codes(int(l)),n*256).copy().reshape(n,256))
ids=np.concatenate(ids); lst=np.concatenate(lst); codes=np.concatenate(codes)
np.save('s/u_ids.npy',ids); np.save('s/u_list.npy',lst); np.save('s/u_codes.npy',codes)
want={int(x):i for i,x in enumerate(ids)}; out=[None]*len(ids)
with open('plan/embed.jsonl','rb') as f:
    for l in f:
        v=int(l[8:24],16)
        if v>=1<<63: v-=1<<64
        j=want.get(v)
        if j is not None and out[j] is None: out[j]=l
miss=sum(o is None for o in out); print(len(ids), 'missing', miss)
with open('s/universe.jsonl','wb') as o:
    for l in out: o.write(l)
