import sqlite3, sys, collections, re
c = sqlite3.connect(f"file:{sys.argv[1]}?mode=ro", uri=True); q=lambda s,p=():c.execute(s,p).fetchall()
rows=q("""select l.targetBookId,l.targetLineId,tl.lineIndex,l.sourceLineId,bl.heRef from link l join line bl on bl.id=l.sourceLineId join line tl on tl.id=l.targetLineId
 where l.baseProvenance=2 and l.connectionTypeId=1 and l.sourceBookId in (select id from book where title like 'שולחן ערוך%')""")
by=collections.defaultdict(list)
for tb,tl,ti,sl,h in rows: by[(tb,tl,ti)].append((sl,h))
ent={e:(p,t,ln) for e,p,t,ln in q("select e.id,e.parentId,t.text,e.lineId from alt_toc_entry e join tocText t on t.id=e.textId where structureId in (select id from alt_toc_structure where key='Seifim')")}
lat=dict(q("select lineId,altTocEntryId from line_alt_toc where structureId in (select id from alt_toc_structure where key='Seifim')"))
kids=collections.defaultdict(list)
for e,(p,t,ln) in ent.items(): kids[p].append(e)
lineidx=dict(q("select id,lineIndex from line where id in (select lineId from alt_toc_entry where structureId in (select id from alt_toc_structure where key='Seifim'))"))
for p in kids: kids[p].sort(key=lambda e: lineidx.get(ent[e][2],-1))
seif=lambda h:h.split(',')[-1].strip()
st=collections.Counter(); ex=[]
for (tb,tl,ti),v in by.items():
    if len({x[0] for x in v})<2: continue
    e=lat.get(tl)
    if e is None: continue
    p,t,ln=ent[e]; m=re.fullmatch(r"(?:סעיף )?([א-ת]{1,4})",t.strip())
    if not m: continue
    cands={seif(h) for _,h in v}
    if m.group(1) not in cands: continue
    sib=kids[p]; i=sib.index(e); prev=ent[sib[i-1]][1].replace("סעיף ","").strip() if i>0 else None
    anchor = (ln==tl)
    if anchor and prev in cands: st["anchor-line, previous seif also a candidate (label may come from a citation)"]+=1; ex.append((tb,ti,t,prev,sorted(cands)))
    elif anchor: st["anchor-line, previous seif not a candidate"]+=1
    else: st["continuation line"]+=1
for k,n in st.items(): print(n,k)
for x in ex[:40]: print(x)
print(len(ex))
V=dict(zip("אבגדהוזחטיכלמנסעפצקרשת",[1,2,3,4,5,6,7,8,9,10,20,30,40,50,60,70,80,90,100,200,300,400]))
g=lambda s:sum(V.get(ch,0) for ch in s)
back=[x for x in ex if g(x[2].replace("סעיף ",""))<g(x[3])]
print("backward label among suspects:",len(back))
for x in back[:30]: print(x)
