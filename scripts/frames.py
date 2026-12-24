import sqlite3, sys, collections
db = sqlite3.connect('file:%s?mode=ro' % sys.argv[1], uri=True)
stats = collections.Counter(); n=0; total=0; hdr=0; chk=0; dictbytes=0; fcsb=0
blocks=collections.Counter()
for (c,) in db.execute('select content from line_content'):
    n+=1; total+=len(c)
    if c[:4]!=b'\x28\xb5\x2f\xfd': stats['nonframe']+=1; continue
    fhd=c[4]; fcs_flag=fhd>>6; single=(fhd>>5)&1; cks=(fhd>>2)&1; did=fhd&3
    didsize=[0,1,2,4][did]; fcssize=[1 if single else 0,2,4,8][fcs_flag]
    wd = 0 if single else 1
    h=4+1+wd+didsize+fcssize
    hdr+=h; chk+=4*cks; dictbytes+=didsize; fcsb+=fcssize
    stats[(fcs_flag,single,cks,did)]+=1
    # first block header
    bh=int.from_bytes(c[h:h+3],'little'); btype=(bh>>1)&3
    blocks[btype]+=1
print('rows',n,'bytes',total,'avg',total/n)
print('header bytes',hdr,'checksum bytes',chk,'dictid bytes',dictbytes,'fcs bytes',fcsb)
print(stats.most_common(10)); print('first block type (0 raw,1 rle,2 compressed)',blocks)
