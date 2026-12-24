import faiss, numpy as np, json
ix=faiss.read_index('dl/base.ivf.faiss', faiss.IO_FLAG_MMAP_IFC)
q=np.fromfile('s/queries.f32',np.float32).reshape(-1,256)
D,I=ix.quantizer.search(q,64); np.save('s/qprobe.npy',I)
sz=np.load('s/sizes.npy')
top1=np.bincount(I[:,0],minlength=4096); top8=np.bincount(I[:,:8].ravel(),minlength=4096)
o=np.argsort(-(top1*8+top8)); cum=np.cumsum(sz[o])
for n in (20,30,40,60,100,150): print(n, cum[n-1], (np.isin(I[:,0],o[:n])).sum(), np.isin(I[:,:8],o[:n]).any(1).sum())
