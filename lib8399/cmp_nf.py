import sqlite3,re,random,sys,collections
o=sqlite3.connect(sys.argv[1])
rows=o.execute("""select l.id,b.heRef,b.content,c.heRef,c.content from link l join line b on b.id=l.sourceLineId join line c on c.id=l.targetLineId
 where l.connectionTypeId=1 and l.targetBookId=3816 and not exists(select 1 from link_anchor a where a.linkId=l.id and a.side=0)""").fetchall()
print('not anchored',len(rows))
random.seed(int(sys.argv[2]) if len(sys.argv)>2 else 1)
strip=lambda s: re.sub(r'<[^>]+>','',s or '')
cat=collections.Counter()
for r in rows:
    dh=re.match(r'\s*<b>(.*?)</b>',r[4] or ''); dh=dh.group(1) if dh else ''
    cat['seif' if re.match(r"סעי",dh) else ('kv' if "כו" in dh else 'plain')]+=1
print(cat)
for r in random.sample(rows,12):
    dh=re.match(r'\s*<b>(.*?)</b>',r[4] or ''); print(r[3].split(',',1)[1], '| DH:', dh.group(1) if dh else None, '\n   BASE:', strip(r[2])[:230])
