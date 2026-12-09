import sys, re, collections
sys.path.insert(0,'/root/shotenv')
from dbread import db, dec
G={'א':1,'ב':2,'ג':3,'ד':4,'ה':5,'ו':6,'ז':7,'ח':8,'ט':9,'י':10,'כ':20,'ל':30,'מ':40,'נ':50,'ס':60,'ע':70,'פ':80,'צ':90,'ק':100,'ר':200,'ש':300,'ת':400,'ך':20,'ם':40,'ן':50,'ף':80,'ץ':90}
def gem(s):
    s=s.strip().replace('"','').replace("'",'').replace('׳','').replace('״','')
    try: return sum(G[c] for c in s) or None
    except KeyError: return None
def split(ref, title):
    rest = ref[len(title):].strip(' ,')
    parts = [p.strip() for p in rest.split(',')]
    return tuple(parts[:-1]), gem(parts[-1])
tot=collections.Counter()
pairs=[r for r in db.execute("select bb.id, bb.title, hb.id, hb.title from book hb join book bb on hb.title='פירושים והערות מהרב יהושע הרטמן על '||bb.title")]
for bid, bt, hid, ht in pairs:
    notes={}  # (section, seg) -> (lineId, printed)
    for lid, ref, c in db.execute('select l.id, l.heRef, c.content from line l join line_content c on c.id=l.id where l.bookId=?', (hid,)):
        if not ref: continue
        sec, seg = split(ref, ht)
        m = re.match(r'\s*(?:<[^>]+>\s*)*\((\d+)\)', dec(c))
        notes[(sec, seg)] = (lid, int(m.group(1)) if m else None)
    linked=set(db.execute('select sourceLineId, targetLineId from link where sourceBookId=? and targetBookId=?', (bid, hid)))
    c=collections.Counter()
    for lid, ref, cc in db.execute('select l.id, l.heRef, c.content from line l join line_content c on c.id=l.id where l.bookId=?', (bid,)):
        t = dec(cc)
        tags = re.findall(r'<i data-commentator="Notes by Rabbi Yehoshua Hartman"([^>]*)>', t)
        if not tags: continue
        if not ref: c['base no ref']+=len(tags); continue
        sec, _ = split(ref, bt)
        first = notes.get((sec, 1)); off = (first[1]-1) if first and first[1] else 0
        for a in tags:
            c['tags']+=1
            if 'data-order' in a: c['has order']+=1; continue
            m = re.search(r'data-label="(\d+)"', a)
            if not m: c['non-decimal']+=1; continue
            n=int(m.group(1)); seg=n-off if n-off>0 else n
            hit=None
            for sh in [0,1,-1,2,-2,3,-3]:
                e=notes.get((sec, seg+sh))
                if e and e[1]==n: hit=e; break
            if not hit: c['no printed match']+=1; continue
            if (lid, hit[0]) not in linked: c['not linked']+=1; continue
            c['anchored']+=1
    print(bt, dict(c)); tot.update(c)
print('TOTAL', dict(tot))
