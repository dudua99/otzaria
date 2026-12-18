import json,re,glob,collections,csv,sys
base="/home/user/work/in/sefaria-extract/json/Mishnah/Acharonim on Mishnah/"
def heb(n):
    s='';
    for v,l in [(400,'ת'),(300,'ש'),(200,'ר'),(100,'ק'),(90,'צ'),(80,'פ'),(70,'ע'),(60,'ס'),(50,'נ'),(40,'מ'),(30,'ל'),(20,'כ'),(10,'י'),(9,'ט'),(8,'ח'),(7,'ז'),(6,'ו'),(5,'ה'),(4,'ד'),(3,'ג'),(2,'ב'),(1,'א')]:
        while n>=v:
            if n in(15,16): s+= 'טו' if n==15 else 'טז'; n=0; break
            s+=l; n-=v
    return s
links=collections.defaultdict(list)
for f in glob.glob('/home/user/work/in/sefaria-extract/links/*.csv'):
    for r in csv.reader(open(f,encoding='utf-8')):
        if len(r)<5: continue
        a,b=r[0],r[1]
        if a.startswith('Boaz on Mishnah ') and b.startswith('Yachin on Mishnah '): links[a].append(b)
        elif b.startswith('Boaz on Mishnah ') and a.startswith('Yachin on Mishnah '): links[b].append(a)
tot=collections.Counter()
rows=[]
for f in sorted(glob.glob(base+'Boaz/*/*/merged.json')):
    title=f.split('/')[-2]; tr=title[len('Boaz on Mishnah '):]
    yf=glob.glob(base+'Yachin/*/Yachin on Mishnah %s/merged.json'%tr)
    if not yf: print('noY',tr); continue
    b=json.load(open(f))['text']; y=json.load(open(yf[0]))['text']
    # markers in yachin: (chapter, comment, seg) -> list of labels
    ymarks=collections.defaultdict(list); allm=collections.Counter()
    for ci,ch in enumerate(y):
        for mi,com in enumerate(ch):
            for si,s in enumerate(com):
                for m in re.finditer(r'\(\s*([א-ת]{1,3})\s*\)',s):
                    ymarks[(ci+1,mi+1)].append((si+1,m.group(1),m.start(),len(s)))
                    allm[ci+1]+=1
    for ci,ch in enumerate(b):
        for ni,note in enumerate(ch):
            if not note or not any(note): continue
            ref='Boaz on Mishnah %s %d:%d'%(tr,ci+1,ni+1)
            ls=links.get(ref,[])
            lab=heb(ni+1)
            status='nolink'
            hits=[]
            for l in ls:
                m=re.match(r'Yachin on Mishnah .* (\d+):(\d+)(?::(\d+))?$',l)
                c,k=int(m.group(1)),int(m.group(2))
                for (si,L,pos,ln) in ymarks.get((c,k),[]):
                    if L==lab and c==ci+1: hits.append((c,k,si,pos,ln))
            if ls: status='marker' if hits else 'linked-nomarker'
            tot[status]+=1
            if len(hits)>1: tot['multi-hit']+=1
            rows.append((tr,ci+1,ni+1,lab,status,';'.join(ls),hits))
    tot['yachin_markers']+=sum(allm.values())
print(tot)
with open('/home/user/work/ana/marks.tsv','w') as o:
    for r in rows: o.write('\t'.join(map(str,r))+'\n')
