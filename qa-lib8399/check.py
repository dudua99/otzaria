import sqlite3,re,random,collections
o=sqlite3.connect('sub_after.db')
rows=o.execute("""select a.linkId,a.charStart,a.label,b.content,c.heRef,c.content from link_anchor a join link l on l.id=a.linkId
 join line b on b.id=l.sourceLineId join line c on c.id=l.targetLineId where l.connectionTypeId=(select id from connection_type where name='COMMENTARY') and l.targetBookId=3816 and a.side=0""").fetchall()
print('anchors',len(rows))
def vis(s):
    s=re.sub(r'<[^>]+>','',s or ''); return re.sub(r'&[^;\s]{1,8};','\uFFFC',s)
NIK=re.compile('[\u0591-\u05C7]')
def norm(w): w=NIK.sub('',w); w=re.sub(r'[^\u05D0-\u05EA]','',w); return w.replace('יי','י').replace('וו','ו')
def loose(a,b):
    a=a.replace('י','').replace('ו',''); b=b.replace('י','').replace('ו','');
    return a==b
bad=[];stat=collections.Counter()
for lid,cs,lab,b,cref,c in rows:
    t=vis(b); m=re.match(r'\s*<b>(.*?)</b>',c or '',re.S); dh=vis(m.group(1)) if m else ''
    words=[norm(w) for w in re.split(r'\s+',dh) if norm(w)]
    # drop trailing כו / וכו / וגו
    while words and words[-1] in ('כו','וכו','וגו','כוי'): words.pop()
    before=[norm(w) for w in re.split(r'\s+',t[:cs]) if norm(w)]
    if not words or not before: stat['empty']+=1; bad.append((cref,dh,t[max(0,cs-50):cs]+'⟦*⟧'+t[cs:cs+15])); continue
    if before[-1]==words[-1]: stat['exact-last']+=1
    elif loose(before[-1],words[-1]): stat['spelling']+=1
    else:
        # dibbur may be "X כו' Y" -> last word Y; else mismatch
        stat['mismatch']+=1; bad.append((cref,dh,t[max(0,cs-50):cs]+'⟦*⟧'+t[cs:cs+15]))
print(stat)
random.seed(2026)
for r in bad[:60]: print(r[0].split(',',1)[1].strip(),'| DH:',r[1][:60],'\n    ',r[2])
