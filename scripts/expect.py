import json,re,glob,collections,csv
base="/home/user/work/in/sefaria-extract/json/Mishnah/Acharonim on Mishnah/"
notes=set()
for f in glob.glob(base+'Boaz/*/*/merged.json'):
    tr=f.split('/')[-2][len('Boaz on '):]
    b=json.load(open(f))['text']
    for ci,ch in enumerate(b):
        for ni,n in enumerate(ch):
            if n and (any(n) if isinstance(n,list) else n): notes.add((tr,ci+1,ni+1))
pairs=set(); c=collections.Counter()
for f in glob.glob('/home/user/work/in/sefaria-extract/links/*.csv'):
    for r in csv.reader(open(f,encoding='utf-8')):
        if len(r)<3: continue
        a,b=r[0],r[1]
        if b.startswith('Boaz on ') and a.startswith('Yachin on '): a,b=b,a
        if not(a.startswith('Boaz on ') and b.startswith('Yachin on ')): continue
        m=re.match(r'Boaz on (.*) (\d+):(\d+)$',a); y=re.match(r'Yachin on (.*) (\d+):(\d+):(\d+)$',b)
        if not m or not y: c['unparsed']+=1; print('U',a,b); continue
        if m.group(1)!=y.group(1): c['other-tractate']+=1; continue
        key=(m.group(1),int(m.group(2)),int(m.group(3)),int(y.group(2)),int(y.group(3)),int(y.group(4)))
        if key in pairs: c['dup']+=1; continue
        pairs.add(key)
        c['same-chapter' if int(m.group(2))==int(y.group(2)) else 'other-chapter']+=1
print('boaz notes',len(notes),'tractates',len({n[0] for n in notes}))
print(c)
