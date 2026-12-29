import sqlite3,re,random,sys,html
o=sqlite3.connect(sys.argv[1])
rows=o.execute("""select a.charStart,a.label,b.content,c.heRef,c.content,b.heRef from link_anchor a join link l on l.id=a.linkId join line b on b.id=l.sourceLineId join line c on c.id=l.targetLineId
 where l.connectionTypeId=1 and l.targetBookId=3816 and a.side=0""").fetchall()
def vis(s):
    s=re.sub(r'<[^>]+>','',s or ''); return re.sub(r'&[^;\s]{1,8};','\uFFFC',s)
random.seed(int(sys.argv[2])); out=[]
for cs,lab,b,cref,c,bref in random.sample(rows,int(sys.argv[3])):
    t=vis(b); dh=re.match(r'\s*<b>(.*?)</b>',c or ''); dh=dh.group(1).strip() if dh else ''
    out.append(f"{cref.split(',',1)[1].strip()} [{lab}] (בסיס {bref.split(',',2)[2].strip()}) DH: {dh}\n    ...{t[max(0,cs-45):cs]}⟦*⟧{t[cs:cs+20]}...")
print('\n'.join(out))
