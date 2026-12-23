import bson, sys, json
d='/tmp/w/dump/dump/sefaria/'
def it(f):
    with open(d+f,'rb') as fh:
        yield from bson.decode_file_iter(fh)
idx=[x for x in it('index.bson') if 'Hitpa' in x.get('title','') or 'התפעלות' in json.dumps(x.get('schema',{}).get('titles',''),ensure_ascii=False)]
for x in idx:
    x2={k:v for k,v in x.items() if k not in('schema','alt_structs')}
    print(json.dumps(x2,ensure_ascii=False,default=str,indent=1)[:3000])
titles={x['title'] for x in idx}
for v in it('texts.bson'):
    if v.get('title') in titles:
        print({k:(v[k] if k!='chapter' else '...') for k in v if k not in ('chapter',)} )
