# python3 -I make_snippets.py <seforim.db v44> <out.json>  — 300 snippets of ~360 chars from tocText, 3 <mark> + one <b> each
import sqlite3, json, random, sys
db=sqlite3.connect(f'file:{sys.argv[1]}?mode=ro', uri=True)
rows=[r[0] for r in db.execute("select text from tocText where length(text) between 20 and 200 limit 20000")]
random.seed(7); out=[]
for _ in range(300):
    s=''
    while len(s)<300: s+=random.choice(rows)+' '
    w=s.split(' ')
    for k in random.sample(range(len(w)),3): w[k]='<mark>'+w[k]+'</mark>'
    k=random.randrange(len(w)-3); w[k]='<b>'+w[k]; w[k+2]+='</b>'
    out.append(' '.join(w))
json.dump(out,open(sys.argv[2],'w'),ensure_ascii=False)
