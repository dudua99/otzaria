import faiss, numpy as np
ix=faiss.read_index('dl/base.ivf.faiss', faiss.IO_FLAG_MMAP_IFC)
print(type(ix), ix.ntotal, ix.nlist, ix.nprobe, ix.by_residual, ix.sq.qtype, ix.d)
il=ix.invlists
sz=np.array([il.list_size(i) for i in range(ix.nlist)])
np.save('s/sizes.npy',sz)
print(sz.min(), sz.max(), sz.mean(), np.median(sz))
t=faiss.vector_to_array(ix.sq.trained); print(len(t), t[:4], t[256:260])
