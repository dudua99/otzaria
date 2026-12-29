import sqlite3,re,collections,random,sys
o=sqlite3.connect('sub_after.db')
rows=o.execute("""select a.linkId,a.charStart,a.label,b.content,c.heRef,c.content,b.heRef from link_anchor a join link l on l.id=a.linkId
 join line b on b.id=l.sourceLineId join line c on c.id=l.targetLineId where l.connectionTypeId=(select id from connection_type where name='COMMENTARY') and l.targetBookId=3816 and a.side=0""").fetchall()
def vis(s):
    s=re.sub(r'<[^>]+>','',s or ''); return re.sub(r'&[^;\s]{1,8};','\uFFFC',s)
NIK=re.compile('[\u0591-\u05C7]')
def raw(w): return NIK.sub('',w)
def norm(w): return re.sub(r'[^\u05D0-\u05EA]','',raw(w))
def nv(w): return norm(w).replace('י','').replace('ו','').replace('ם','מ').replace('ן','נ').replace('ץ','צ').replace('ף','פ').replace('ך','כ')
SEIF=re.compile(r'^\s*(?:ס(?:עי(?:ף|[\'׳])?\s*[א-ת]{1,3}|[א-ת]{0,2}["״\'׳][א-ת]?)|[א-ת])[\s.]+')
def match_end(dhw, before):
    # dhw: list of raw dh words (first segment); check they end the base text before anchor (abbrev aware)
    i=len(before)-1
    for w in reversed(dhw):
        if i<0: return False
        if re.search(r'["״]',w):   # abbreviation like וי"א -> letters spread over k words
            letters=norm(w); k=len(letters)
            ok=False
            for k2 in range(1,len(letters)+1):
                seg=before[max(0,i-k2+1):i+1]
                if nv(''.join(seg)).startswith(nv(letters[:1])) and (len(seg)==1 and nv(seg[0])[:2]==nv(letters)[:2] or ''.join(norm(s)[:1] for s in seg)[-len(letters):]==letters[-len(seg):] ):
                    i-=len(seg); ok=True; break
            if not ok: return False
        else:
            if nv(before[i])!=nv(w): return False
            i-=1
    return True
stat=collections.Counter(); bad=[]
for lid,cs,lab,b,cref,c,bref in rows:
    t=vis(b); m=re.match(r'\s*<b>(.*?)</b>',c or '',re.S); dh=vis(m.group(1)).strip() if m else ''
    chap=cref.split(',',1)[1].rsplit(',',1)[0]
    dh2=dh
    if SEIF.match(dh): dh2=SEIF.sub('',dh,1)
    seg=re.split(r'\s(?:ו?כו|וגו)[\'׳]?(?=[\s.]|$)',' '+dh2)[0].strip().rstrip('.:').strip()
    dhw=[w for w in seg.split() if norm(w)]
    before=[w for w in re.split(r'\s+',t[:cs]) if norm(w)]
    if dhw and before and match_end(dhw[-1:],before):
        stat['last-word-ok']+=1
    else:
        stat['check']+=1; bad.append((cref.split(',',1)[1].strip(),dh,t[max(0,cs-60):cs]+'⟦*⟧'+t[cs:cs+15]))
print(stat)
random.seed(5)
for r in bad[:int(sys.argv[1])]: print(r[0],'| DH:',r[1][:70],'\n    ',r[2])
print('=== residual after variant filter')
def v2(a,b):
    a2=nv(a); b2=nv(b)
    if a2.endswith('נ'): a2=a2[:-1]+'מ'
    if b2.endswith('נ'): b2=b2[:-1]+'מ'
    if a2==b2: return True
    if re.search("['׳]$",raw(a).rstrip('.:')) and b2.startswith(a2): return True   # אפי' -> אפילו
    if re.search("['׳]$",raw(b)) and a2.startswith(b2): return True
    return False
res=[]
for r in bad:
    cref,dh,ctx=r
    before=ctx.split('⟦*⟧')[0].split()
    dh2=SEIF.sub('',dh,1) if SEIF.match(dh) else dh
    seg=re.split(r'\s(?:ו?כו|וגו)[\'׳]?(?=[\s.]|$)',' '+dh2)[0].strip().rstrip('.:').strip().split()
    if seg and before and (v2(seg[-1],before[-1]) or (re.search(r'["״]',seg[-1]))): continue
    res.append(r)
print(len(res))
for r in res: print(r[0],'| DH:',r[1][:70],'\n    ',r[2])
