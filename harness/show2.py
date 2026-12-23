import sqlite3, pickle, re, html, sys
db = sqlite3.connect('/tmp/w/h/small.db')
rows = pickle.load(open('/tmp/w/h/rows.pkl','rb'))
def load(p):
    d = {}
    for l in open(p, encoding='utf-8'):
        if l.startswith('#'): continue
        a, s, c, lab = l.rstrip('\n').split('\t'); d[int(a)] = (int(s), int(c), lab)
    return d
n = load('/tmp/w/h/out_n.tsv'); b = load('/tmp/w/h/out_b.tsv')
def vis(h): return html.unescape(re.sub(r'<[^>]+>', '', h))
def strip(s): return re.sub(r'[\u0591-\u05C7]', '', s)
def render(lineid, anchors):
    t = vis(db.execute('select content from line where id=?', (lineid,)).fetchone()[0])
    out = t
    for off, lab in sorted(anchors, reverse=True):
        out = out[:off] + '⟦' + lab + '⟧' + out[off:]
    return strip(out)
sel = sys.argv[1]
for g, kind, k, base, ob, nb, tl in sorted(rows, key=lambda r: (r[1], r[3], r[2])):
    if kind != sel: continue
    sl = (nb or ob)[0]
    ref = db.execute('select heRef from line where id=?', (sl,)).fetchone()[0]
    com = db.execute('select heRef, content from line where id=?', (tl,)).fetchone()
    dib = re.search(r'<b>(.*?)</b>', com[1]); dib = strip(vis(dib.group(1))) if dib else strip(vis(com[1]))[:40]
    d = n if kind != 'removed' else b
    anchors = [(v[1], ('*' if kk==k else '')+v[2]) for kk, v in d.items() if v[0] == sl and db.execute('select targetBookId from link where id=?', (kk,)).fetchone()[0] == db.execute('select targetBookId from link where id=?', (k,)).fetchone()[0]]
    lab = (nb or ob)[2]
    print(f'## {kind} link {k} | {ref} | letter {lab} | dibbur: {dib}')
    r=render(sl, anchors); i=r.find('⟦*'); print('   ', ('…' if i>200 else '')+r[max(0,i-200):i+120])
