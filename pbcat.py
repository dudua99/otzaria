import sys,json
def varint(b,i):
    r=s=0
    while True:
        c=b[i]; i+=1; r|=(c&0x7f)<<s; s+=7
        if c<0x80: return r,i
def fields(b):
    i=0
    while i<len(b):
        k,i=varint(b,i); f,t=k>>3,k&7
        if t==0: v,i=varint(b,i)
        elif t==2:
            l,i=varint(b,i); v=b[i:i+l]; i+=l
        elif t==5: v=b[i:i+4]; i+=4
        elif t==1: v=b[i:i+8]; i+=8
        else: raise Exception('wt %d'%t)
        yield f,t,v
out=[]
def book(b,path):
    d={'path':path,'authors':[]}
    for f,t,v in fields(b):
        if f==1: d['id']=v
        elif f==2: d['title']=v.decode()
        elif f==5: d['authors'].append(v.decode())
        elif f==6: d['totalLines']=v
    out.append(d)
def cat(b,path):
    title=None; subs=[]; books=[]
    for f,t,v in fields(b):
        if f==2: title=v.decode()
        elif f==5: books.append(v)
        elif f==6: subs.append(v)
    p=path+[title]
    for x in books: book(x,'/'.join(p))
    for x in subs: cat(x,p)
data=open(sys.argv[1],'rb').read()
for f,t,v in fields(data):
    if f==1: cat(v,[])
json.dump(out,open(sys.argv[2],'w'),ensure_ascii=False)
print(len(out), out[:3])
