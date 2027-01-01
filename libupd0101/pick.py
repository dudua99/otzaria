exec(open('diff.py').read().split('for b in map')[0])
import difflib,json,re
out=[]
for b in [3552,7617,3704,3655,2853]:
    a=lines(o,b); z=lines(n,b)
    sm=difflib.SequenceMatcher(None,a,z,autojunk=False)
    moved=[]; fuzzy=[]
    for tag,i1,i2,j1,j2 in sm.get_opcodes():
        if tag=='equal' and i1!=j1:
            moved+= [(i,j1+i-i1) for i in range(i1,i2) if len(re.sub('<[^>]+>','',a[i]))>40]
        if tag=='replace' and i2-i1==j2-j1 and i1!=j1:
            fuzzy+= [(i,j1+i-i1) for i in range(i1,i2) if len(a[i])>40]
    m=moved[len(moved)//2] if moved else None
    f=fuzzy[len(fuzzy)//2] if fuzzy else None
    title=o.execute('select title from book where id=?',(b,)).fetchone()[0]
    print(b,title,'moved',len(moved),m,'fuzzy',len(fuzzy),f)
    out.append(dict(id=b,title=title,moved=m,movedOld=a[m[0]] if m else None,fuzzy=f,fuzzyOld=a[f[0]] if f else None,fuzzyNew=z[f[1]] if f else None))
json.dump(out,open('/tmp/w/picks.json','w'),ensure_ascii=False,indent=1)
