import csv,json,sqlite3,glob,collections,sys,re
csv.field_size_limit(10**9)
eng2he=json.load(open('/root/sx/titles.json'))
c=sqlite3.connect('file:/root/lib/seforim.db?mode=ro',uri=True)
he2id=collections.defaultdict(list)
for i,t,h in c.execute("select id,title,heRef from book where sourceId=1"):
    he2id[t].append(i)
    if h and h!=t: he2id[h].append(i)
dbids=set(i for v in he2id.values() for i in v)
def norm(v):
    v=v.strip().lower().replace(' ','_')
    m={'commentary':'COMMENTARY','super_commentary':'SUPER_COMMENTARY','supercommentary':'SUPER_COMMENTARY','targum':'TARGUM','reference':'REFERENCE','midrash':'MIDRASH','quotation':'QUOTATION','quotation_auto':'QUOTATION','quotation_auto_tanakh':'QUOTATION','mesorat_hashas':'MESORAT_HASHAS','ein_mishpat':'EIN_MISHPAT','ein_mishpat_/_ner_mitsvah':'EIN_MISHPAT','ein_mishpat_/_ner_mitzvah':'EIN_MISHPAT','dibur_hamatchil':'DIBUR_HAMATCHIL','parshanut':'PARSHANUT','mishnah_in_talmud':'MISHNAH_IN_TALMUD','related':'RELATED','related_passage':'RELATED','sifrei_mitzvot':'SIFREI_MITZVOT','essay':'ESSAY','allusion':'ALLUSION','liturgy':'LITURGY','elucidation':'ELUCIDATION','ellucidation':'ELUCIDATION','explication':'EXPLICATION','law':'LAW','summary':'SUMMARY','footnotes':'FOOTNOTES','':'BLANK','none':'BLANK','other':'OTHER'}
    return m.get(v,'UNK:'+v)
cache={}
def bid(text):
    if text in cache: return cache[text]
    t=text; r=None
    while True:
        he=eng2he.get(t)
        if he and he in he2id: r=he2id[he][0]; break
        if ',' not in t: break
        t=t.rsplit(',',1)[0].strip()
    cache[text]=r; return r
pairtypes=collections.defaultdict(collections.Counter)
rows=unres=0
for f in sorted(glob.glob('/root/sx/x/links/links[0-9]*.csv')):
    with open(f,newline='',encoding='utf-8') as fh:
        rd=csv.reader(fh); h=next(rd)
        for row in rd:
            if len(row)<5: continue
            rows+=1
            a=bid(row[3]); b=bid(row[4])
            if a is None or b is None: unres+=1; continue
            pairtypes[frozenset((a,b))][norm(row[2])]+=1
print('csv rows',rows,'unresolved',unres,'pairs',len(pairtypes),file=sys.stderr)
types=['COMMENTARY','OTHER','REFERENCE','TARGUM','MIDRASH','RELATED','SUPER_COMMENTARY','EIN_MISHPAT','MESORAT_HASHAS','QUOTATION','SIFREI_MITZVOT','MISHNAH_IN_TALMUD','ALLUSION','LITURGY','EXPLICATION','LAW']
res=collections.defaultdict(collections.Counter)
examples=collections.defaultdict(list)
q="""select l.sourceBookId,l.targetBookId,ct.name,count(*) from link l join connection_type ct on ct.id=l.connectionTypeId
 join book sb on sb.id=l.sourceBookId join book tb on tb.id=l.targetBookId where sb.sourceId=1 and tb.sourceId=1 and ct.name<>'LINKER' group by 1,2,3"""
for s,t,ty,n in c.execute(q):
    pt=pairtypes.get(frozenset((s,t)))
    if not pt: k='pair_not_in_sefaria'
    elif pt.get(ty): k='same_type_in_sefaria'
    elif pt.get('BLANK'): k='sefaria_blank_type_inferred'
    else: k='type_differs_from_sefaria'
    res[ty][k]+=n
    if k in('pair_not_in_sefaria','type_differs_from_sefaria') and len(examples[(ty,k)])<6: examples[(ty,k)].append((s,t,n,dict(pt) if pt else None))
json.dump({'res':res,'ex':{f'{a}|{b}':v for (a,b),v in examples.items()}},open('/root/an/cmp.json','w'),ensure_ascii=False,indent=1,default=list)
for ty in types:
    r=res[ty]; tot=sum(r.values())
    print(ty,tot,dict(r))
# row-level excess per (pair,type)
ex=collections.Counter(); de=collections.Counter(); tot=collections.Counter(); top=collections.defaultdict(list)
for s,t,ty,n in c.execute(q):
    pt=pairtypes.get(frozenset((s,t)))
    if not pt: continue
    cn=pt.get(ty,0)
    if ty in('OTHER','REFERENCE','RELATED','MIDRASH','TARGUM','COMMENTARY'): cn+=pt.get('BLANK',0) if ty!='COMMENTARY' else 0
    tot[ty]+=n
    if n>cn: ex[ty]+=n-cn; top[ty].append((n-cn,s,t,n,cn))
    else: de[ty]+=cn-n
print('ROWLEVEL type: db_rows_in_shared_pairs, excess_over_csv, deficit')
for ty in types: print(ty,tot[ty],ex[ty],de[ty], sorted(top[ty],reverse=True)[:3])
print('CONC')
ours=collections.defaultdict(collections.Counter)
for s,t,ty,n in c.execute(q):
    if ty not in ('COMMENTARY','OTHER','REFERENCE','SUPER_COMMENTARY'): continue
    pt=pairtypes.get(frozenset((s,t)))
    if not pt: ours[ty][(s,t)]+=n; continue
    cn=pt.get(ty,0)+(pt.get('BLANK',0) if ty in('OTHER','REFERENCE') else 0)
    if n>cn: ours[ty][(s,t)]+=n-cn
tt=lambda i:c.execute("select title from book where id=?",(i,)).fetchone()[0]
for ty,cnt in ours.items():
    tot=sum(cnt.values()); acc=0
    for k,(p,n) in enumerate(cnt.most_common(),1):
        acc+=n
        if acc>=0.8*tot: break
    print(ty,'ours',tot,'pairs',len(cnt),'pairs for 80%',k, [(tt(a),tt(b),n) for (a,b),n in cnt.most_common(4)])
# ranges in csv
