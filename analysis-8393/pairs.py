import csv,collections,glob,json,os,pickle
meta={}
for f in glob.glob('schemas/*.json'):
    try: d=json.load(open(f))
    except Exception: continue
    t=d.get('title') or os.path.basename(f)[:-5].replace('_',' ')
    meta[t]=dict(dep=d.get('dependence'),base=[b['en'] for b in (d.get('base_text_titles') or [])],coll=(d.get('collective_title') or {}).get('en'),cats=d.get('categories'))
tot=collections.Counter(); typ=collections.Counter(); blank=collections.Counter()
for f in glob.glob('links/links[0-9]*.csv'):
    for r in csv.reader(open(f)):
        if len(r)<5 or r[0]=='Citation 1': continue
        k=tuple(sorted((r[3],r[4])))
        tot[k]+=1
        if r[2]=='commentary': typ[k]+=1
        elif r[2]=='': blank[k]+=1
pickle.dump((meta,tot,typ,blank),open('/tmp/sx/pairs.pkl','wb'))
