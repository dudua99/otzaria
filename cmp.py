# השוואת מהרש"א חידושי הלכות: ייצוא ספריא 2026-12-17 מול ספרייה v44
import json, sqlite3, re, glob, os, sys, html
import zstandard as zstd
base = '/root/w/lib44'
db = sqlite3.connect(f'{base}/seforim.db')
d = zstd.ZstdCompressionDict(db.execute("select dict from zstd_dict where id=32768").fetchone()[0])
dec = zstd.ZstdDecompressor(dict_data=d)
def content(b):
    if isinstance(b, str): return b
    return dec.decompress(b).decode('utf-8')
def norm(s):
    s = re.sub(r'<[^>]+>', '', s); s = html.unescape(s)
    return re.sub(r'\s+', ' ', s).strip()
HEB = 'אבגדהוזחטיכלמנסעפצקרשת'
def gem(n):
    out = ''
    for v, ch in [(400,'ת'),(300,'ש'),(200,'ר'),(100,'ק'),(90,'צ'),(80,'פ'),(70,'ע'),(60,'ס'),(50,'נ'),(40,'מ'),(30,'ל'),(20,'כ'),(10,'י'),(9,'ט'),(8,'ח'),(7,'ז'),(6,'ו'),(5,'ה'),(4,'ד'),(3,'ג'),(2,'ב'),(1,'א')]:
        while n >= v: out += ch; n -= v
    return out.replace('יה','טו').replace('יו','טז')
rows = []
DIFF=[]
SRC={}
files = sorted(glob.glob(f'{base}/json/Talmud/Bavli/Acharonim on Talmud/Chidushei Halachot/*/*/merged.json'))
for f in files:
    m = json.load(open(f))
    title = m['title']; heTitle = m.get('heTitle')
    he = f'מהרש"א - {heTitle}' if heTitle else None
    tr = heTitle.split(' על ')[-1].replace('מסכת ', '').strip()
    if 'Alternate' in title:
        bk = db.execute("select id, title from book where id=2929").fetchall()
    else:
        bk = db.execute("select b.id, b.title from book b where b.title in (?, ?)", (f'מהרש"א - חידושי הלכות על {tr}', f'מהרש"א - חידושי הלכות על מסכת {tr}')).fetchall()
    if not bk:
        rows.append((title, 'NO BOOK', heTitle)); continue
    bid = bk[0][0]
    lines = db.execute("select l.lineIndex, l.heRef, c.content from line l join line_content c on c.id=l.id where l.bookId=? order by l.lineIndex", (bid,)).fetchall()
    lib = {}
    for li, ref, c in lines:
        if not ref: continue
        mm = re.search(r', ([^,]+?)([.:]), [א-ת]+$', ref)
        if not mm: continue
        lib.setdefault((mm.group(1), mm.group(2)), []).append(norm(content(c)))
    src = {}
    for i, seg in enumerate(m['text']):
        if not seg: continue
        segs = [norm(s) for s in seg if isinstance(s, str) and norm(s)]
        if segs: src[(gem(i//2+1), '.:'[i%2])] = segs
    keys = sorted(set(src) | set(lib), key=lambda k: (k in src and list(src).index(k)) if k in src else 9999)
    lost = [(k, src.get(k, []), lib.get(k, [])) for k in set(src)|set(lib) if src.get(k, []) != lib.get(k, [])]
    rows.append((title, bid, bk[0][1], sum(map(len, src.values())), sum(map(len, lib.values())), len(lost), [(k,len(a),len(b)) for k,a,b in lost][:6]))
    DIFF.extend((title,)+x for x in lost)
    SRC[title]=(bid,src,lib)
for r in rows: print(r)
import pickle; pickle.dump((rows,DIFF,SRC), open('rows.pkl','wb'))
