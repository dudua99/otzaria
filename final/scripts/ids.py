"""on-disk id options: ids as ordinals of keys.olk. python3 -I ids.py base slot_ord.u32"""
import sys, struct, mmap, numpy as np, json, time
src, sof = sys.argv[1:3]
fh=open(src,'rb'); m=mmap.mmap(fh.fileno(),0,access=mmap.ACCESS_READ)
il=m.find(b'ilar'); nl,cs=struct.unpack_from('<QQ',m,il+4); sizes=np.frombuffer(m,'<u8',nl,il+32).astype(np.int64)
o=np.fromfile(sof,np.uint32).astype(np.int64); n=len(o); assert n==sizes.sum()
res={"slots":int(n),"raw_int64":8*int(n),"max_ordinal":int(o.max()),"fixed_24bit":3*int(n)+0}
st=np.concatenate([[0],np.cumsum(sizes)])
vb=0; forb={64:0,256:0}; sortedb=0
for l in range(nl):
    x=o[st[l]:st[l+1]]; d=np.diff(np.concatenate([[0],x])); z=(d<<1)^(d>>63)
    vb+=int(np.where(z<128,1,np.where(z<16384,2,np.where(z<2097152,3,4))).sum())
    for B in forb:
        for s in range(0,len(x),B):
            y=x[s:s+B]; dd=np.diff(y); zz=(dd<<1)^(dd>>63); w=int(zz.max()).bit_length() if len(zz) else 0
            forb[B]+=4+1+(len(dd)*w+7)//8   # first ordinal u32 + width + packed deltas
res["delta_varint_per_list"]=vb+8*int(nl)
for B,v in forb.items(): res[f"for_delta_block{B}"]=v
# if a list were stored in ordinal order (its codes re-ordered), ids become a sorted run: bound
srt=0
for l in range(nl):
    x=np.sort(o[st[l]:st[l+1]]); d=np.diff(np.concatenate([[0],x])); srt+=int(np.where(d<128,1,np.where(d<16384,2,np.where(d<2097152,3,4))).sum())
res["sorted_delta_varint_if_lists_reordered"]=srt
print(json.dumps(res))
