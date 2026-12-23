import json,subprocess,os,sys,collections
sys.path.insert(0,'/tmp/w2514b/s'); from decisions import D,NOTES
os.chdir('/tmp/w2514b/lib')
o=json.load(open('/tmp/w2514b/s/rows.json'))
protect={p:set(v) for p,v in json.load(open('/tmp/w2514b/s/protect.json')).items()}
def run(*a): r=subprocess.run(a,capture_output=True,text=True); assert r.returncode==0,(a,r.stderr); return r.stdout
run('git','checkout','-q','-B','ocr-2514b','main')
books=list(collections.OrderedDict.fromkeys(x['book'] for x in o))
seen=set()
for b in books:
    xs=[x for x in o if x['book']==b]; p=xs[0]['p']
    raw=open(p,encoding='utf-8',newline='').read(); lines=raw.split('\n'); n0=len(lines)
    edits=collections.defaultdict(list); cnt=collections.Counter()
    for x in xs:
        key=(x['p'],x['ln'],x['pos'])
        dec,note=D.get(x['i'],('accept',''))
        if x['ln'] in protect.get(p,set()) or x['ln']-1 in protect.get(p,set()) or x['ln']+1 in protect.get(p,set()):
            x['dec']='pr'; x['note']='שורה שמשתנה ב-PR פתוח #2498 (תיקון מהבוט, 23.12) — הושארה'; cnt['pr']+=1; continue
        if key in seen: x['dec']='dup'; x['note']=note or 'כפילות'; cnt['dup']+=1; continue
        seen.add(key)
        x['dec']=dec; x['note']=note or NOTES.get(x['i'],'')
        if dec=='accept': edits[x['ln']].append((x['pos'],x['w'],x['c']))
        elif dec.startswith('other:'): edits[x['ln']].append((x['pos'],x['w'],dec[6:]))
        cnt[dec.split(':')[0]]+=1
    for ln,es in edits.items():
        L=lines[ln-1]
        for pos,w,c in sorted(es,reverse=True):
            assert L[pos:pos+len(w)]==w,(b,ln,w); L=L[:pos]+c+L[pos+len(w):]
        lines[ln-1]=L
    new='\n'.join(lines); assert len(new.split('\n'))==n0
    # check: every changed line differs only at the edited words
    old=raw.split('\n')
    for i,(a,c2) in enumerate(zip(old,lines)):
        if a!=c2: assert i+1 in edits,(b,i+1)
    open(p,'w',encoding='utf-8',newline='').write(new)
    k=sum(len(v) for v in edits.values())
    if k==0: print('no edits',b); continue
    run('git','add',p)
    msg=f"תיקון: {b} — {k} טעויות סריקה\n\nמתוך רשימת החשדות ב-otzaria-library#2514. כל מקום נקרא בהקשר; תוקנה רק המילה המסומנת. {sum(v for kk,v in cnt.items() if kk not in ('accept','other'))} מקומות נשארו ללא שינוי (פירוט בטבלה)."
    run('git','-c','user.name=dudua99','-c','user.email=99@9900.co.il','-c','commit.gpgsign=false','commit','-q','-m',msg)
    print(b, dict(cnt), 'edits',k, 'lines',n0)
json.dump(o,open('/tmp/w2514b/s/rows_dec.json','w'),ensure_ascii=False)
