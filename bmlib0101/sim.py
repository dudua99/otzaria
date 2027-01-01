import sqlite3, random, re, json, sys, collections
import zstandard as zs
V44='/tmp/lib/v44.db'; P='/tmp/lib/patch.db'
o=sqlite3.connect(V44); p=sqlite3.connect(P)
D=zs.ZstdDecompressor(dict_data=zs.ZstdCompressionDict(o.execute('select dict from zstd_dict').fetchone()[0]))
def dec(x):
    if x is None: return ''
    if isinstance(x,str): return x
    return D.decompress(x,max_output_size=1<<24).decode()
deleted_books={r[0] for r in p.execute('select id from delete_book')}
del_lines={r[0] for r in p.execute('select id from delete_line')}
up_lines=collections.defaultdict(list)
for r in p.execute('select id,bookId,lineIndex,heRef,tocEntryId from upsert_line'): up_lines[r[1]].append(r)
up_content=dict(p.execute('select id,content from upsert_line_content'))
up_ltoc=dict(p.execute('select lineId,tocEntryId from upsert_line_toc'))
del_ltoc={r[0] for r in p.execute('select lineId from delete_line_toc')}
def ltoc44(lid):
    r=o.execute('select tocEntryId from line_toc where lineId=?',(lid,)).fetchone(); return r[0] if r else None
del_toc={r[0] for r in p.execute('select id from delete_tocEntry')}
up_toc={r[0]:r for r in p.execute('select id,bookId,parentId,textId,level,lineId from upsert_tocEntry')}
del_toctext={r[0] for r in p.execute('select id from delete_tocText')}
up_toctext=dict(p.execute('select id,text from upsert_tocText'))
def toctext44(i): 
    r=o.execute('select text from tocText where id=?',(i,)).fetchone(); return r[0] if r else None
def toctext45(i):
    if i in up_toctext: return up_toctext[i]
    if i in del_toctext: return None
    return toctext44(i)
TAG=re.compile(r'<[^>]+>'); NIK=re.compile(r'[\u0591-\u05C7]')
def disp(s): return re.sub(r'\s+',' ',TAG.sub(' ',s)).strip()
def letters(s): return re.sub(r'[^\u05D0-\u05EAa-zA-Z0-9]','',NIK.sub('',TAG.sub(' ',s)))
def words7(s): return ' '.join(NIK.sub('',disp(s)).split()[:7])
def v44book(b):
    return [(r[0],r[1],r[2],r[3],dec(r[4])) for r in o.execute('select l.id,l.lineIndex,l.heRef,l.tocEntryId,lc.content from line l join line_content lc on lc.id=l.id where l.bookId=? order by l.lineIndex',(b,))]
def v45book(b,old):
    rows={r[0]:list(r) for r in old if r[0] not in del_lines}
    for (i,bb,li,he,te) in up_lines.get(b,[]):
        c=dec(up_content[i]) if i in up_content else (rows[i][4] if i in rows else '')
        rows[i]=[i,li,he,te,c]
    out=sorted(rows.values(),key=lambda r:r[1])
    assert [r[1] for r in out]==list(range(len(out))), ('gap',b)
    return out
def tocs(b,ver):
    ents={}
    for r in o.execute('select id,bookId,parentId,textId,level,lineId from tocEntry where bookId=?',(b,)):
        if ver==45 and r[0] in del_toc: continue
        ents[r[0]]=r
    if ver==45:
        for i,r in up_toc.items():
            if r[1]==b: ents[i]=r
    return ents
def path(ents,eid,ver):
    out=[]; seen=0
    while eid is not None and eid in ents and seen<50:
        e=ents[eid]; out.append((toctext45 if ver==45 else toctext44)(e[3])); eid=e[2]; seen+=1
    return tuple(reversed(out))
books=[b for b in up_lines if b not in deleted_books]
MODE=sys.argv[1] if len(sys.argv)>1 else 'random'
rnd=random.Random(101)
# sample lines uniformly over lines of changed books (text lines only)
sizes={}
for b in books:
    r=o.execute('select totalLines from book where id=?',(b,)).fetchone()
    if r: sizes[b]=r[0]
pool=[b for b in sizes if sizes[b]]
print('changed books in v44',len(pool),'lines',sum(sizes.values()))
tot=sum(sizes[b] for b in pool)
samples=[]; cache={}; cache2={}
res=collections.Counter(); rows=[]
tries=0
moved=[]
if MODE=='moved':
    for (i,b,li,he,te) in (r for v in up_lines.values() for r in v):
        r=o.execute('select lineIndex from line where id=?',(i,)).fetchone()
        if r and r[0]!=li and b in sizes: moved.append((b,r[0]))
    for i in del_lines:
        r=o.execute('select bookId,lineIndex from line where id=?',(i,)).fetchone()
        if r and r[0] in sizes: moved.append((r[0],r[1]))
    print('moved or edited v44 lines in changed books',len(moved))
    rnd.shuffle(moved); moved=sorted(moved[:290])
it=iter(moved)
while len(samples)<200 and tries<5000:
    tries+=1
    if MODE=='moved':
        try: b,x=next(it)
        except StopIteration: break
    else:
      x=rnd.randrange(tot)
      for b in pool:
        if x<sizes[b]: break
        x-=sizes[b]
    if b not in cache:
        if len(cache)>40: cache.clear()
        old=v44book(b); cache[b]=(old,v45book(b,old))
    old,new=cache[b]
    if x>=len(old): continue
    L=old[x]
    if len(letters(L[4]))<15: continue
    samples.append((b,x))
    # truth
    pos45={r[0]:r[1] for r in new}
    if b not in cache2:
        cache2.clear()
        idx45=collections.defaultdict(list)
        for k in new: idx45[letters(k[4])].append(k[1])
        cnt44=collections.Counter(letters(k[4]) for k in old)
        cache2[b]=(idx45,cnt44)
    idx45,cnt44=cache2[b]
    def uniq_map(i):
        t=letters(old[i][4])
        return idx45[t][0] if cnt44[t]==1 and len(idx45.get(t,()))==1 else None
    if L[0] in pos45: truth=pos45[L[0]]; tkind='same-id'
    elif uniq_map(x) is not None: truth=uniq_map(x); tkind='text-unique'
    else:
        # nearest unique unchanged neighbours on both sides, same gap -> same offset
        a=next(((i,uniq_map(i)) for i in range(x-1,max(-1,x-60),-1) if uniq_map(i) is not None),None)
        z=next(((i,uniq_map(i)) for i in range(x+1,min(len(old),x+60)) if uniq_map(i) is not None),None)
        if a and z and (z[1]-a[1])==(z[0]-a[0]): truth=a[1]+(x-a[0]); tkind='edited' if letters(L[4]) not in idx45 else 'text-repeated'
        else: truth=None; tkind=None
    if truth is None:
        res['truth-unknown']+=1; rows.append(dict(book=b,old=x,truth=None)); continue
    r=dict(book=b,old=x,truth=truth,tkind=tkind,shift=truth-x)
    # M1 index
    r['index']= x<len(new) and x==truth
    # M2 heRef
    he=L[2]
    if he and not re.search(r' %d$'%(x+1),he):
        c=[k[1] for k in new if k[2]==he]
        r['heRef']= (min(c,key=lambda k:abs(k-x))==truth) if c else False
        r['heRefAmbig']=len(c)
    else: r['heRef']=None
    # M3 toc breadcrumb -> heading line; M3b heading + old offset (new field)
    e44=tocs(b,44); e45=tocs(b,45)
    te=ltoc44(L[0])
    if te is not None and te in e44:
        pth=path(e44,te,44)
        hl44=o.execute('select lineIndex from line where id=?',(e44[te][5],)).fetchone() if e44[te][5] else None
        cand=[i for i in e45 if path(e45,i,45)==pth]
        if cand and hl44:
            lid=e45[cand[0]][5]; hl45=pos45.get(lid)
            r['toc']= hl45==truth
            r['tocOffset']= hl45 is not None and hl45+(x-hl44[0])==truth
            r['tocAmbig']=len(cand)
        else: r['toc']=False; r['tocOffset']=False
    else: r['toc']=None; r['tocOffset']=None
    # M4 label: 7 first words
    lab=words7(L[4])
    c=[k[1] for k in new if words7(k[4]).startswith(lab)] if lab else []
    r['label']= (min(c,key=lambda k:abs(k-x))==truth) if c else False
    r['labelAmbig']=len(c)
    # M5 text evidence (line letters + neighbors), like NoteLocator (new field)
    lt=letters(L[4]); c=[k[1] for k in new if letters(k[4])==lt]
    if not c:
        # edited line: place between unchanged neighbours
        bt=letters(old[x-1][4]) if x>0 else None; at=letters(old[x+1][4]) if x+1<len(old) else None
        cb=[k[1]+1 for k in new if bt and letters(k[4])==bt]; ca=[k[1]-1 for k in new if at and letters(k[4])==at]
        both=set(cb)&set(ca)
        c=list(both) or cb or ca
    if len(c)>1:
        def nb(k):
            s=0
            for d in (1,2):
                if x-d>=0 and k-d>=0 and letters(old[x-d][4])==letters(new[k-d][4]): s+=1
                if x+d<len(old) and k+d<len(new) and letters(old[x+d][4])==letters(new[k+d][4]): s+=1
            return (-s,abs(k-x))
        c=[min(c,key=nb)]
    r['evidence']= bool(c) and c[0]==truth
    # M6 index, but checked against label: keep index if its line starts with the label, else label search
    r['indexLabel']= r['index'] if (x<len(new) and words7(new[x][4]).startswith(lab)) else r['label']
    rows.append(r)
json.dump(rows,open('/tmp/bm/rows-%s.json'%MODE,'w'),ensure_ascii=False)
ok=[r for r in rows if r.get('truth') is not None]
print('samples',len(rows),'truth known',len(ok),'books',len({r['book'] for r in rows}))
print('unknown truth',len(rows)-len(ok));print('shifted (truth!=old)',sum(1 for r in ok if r['shift']!=0),'truth kinds',collections.Counter(r['tkind'] for r in ok))
for m in ['index','heRef','toc','tocOffset','label','evidence','indexLabel']:
    app=[r for r in ok if r.get(m) is not None]
    print(m,'applicable',len(app),'correct',sum(1 for r in app if r[m]),'| on shifted:',sum(1 for r in app if r[m] and r['shift']!=0),'/',sum(1 for r in app if r['shift']!=0))
