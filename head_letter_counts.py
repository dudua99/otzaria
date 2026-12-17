import sqlite3, zstandard, re, collections
db = sqlite3.connect('/root/.local/share/otzaria/books/seforim.db')
d = db.execute('select dict from zstd_dict where id=32768').fetchone()[0]
dctx = zstandard.ZstdDecompressor(dict_data=zstandard.ZstdCompressionDict(d))
def text(b):
    if isinstance(b, str): return b
    try: return dctx.decompress(b).decode()
    except Exception: return zstandard.ZstdDecompressor().decompress(b).decode()
q = '''select bs.title, bt.title, a.label, tl.heRef, lc.content
from link l join link_anchor a on a.linkId=l.id and a.side=0 and a.charEnd is null
join book bs on bs.id=l.sourceBookId join book bt on bt.id=l.targetBookId
join line tl on tl.id=l.targetLineId join line_content lc on lc.id=l.targetLineId
where bs.title in ('שולחן ערוך, אורח חיים','שולחן ערוך, יורה דעה','שולחן ערוך, אבן העזר','שולחן ערוך, חושן משפט','טור') or bs.title like 'שולחן ערוך הרב%' '''
L='[א-ת]{1,4}'
TOK = re.compile(r'^(\s*)(\((?P<p>'+L+r')\)|\[(?P<b>'+L+r')\]|\{(?P<c>'+L+r')\}|(?P<r>'+L+r')\))(?=\s)')
res = collections.defaultdict(collections.Counter)
forms = collections.defaultdict(collections.Counter)
for bs, bt, label, heref, c in db.execute(q):
    t = text(c)
    lab = (label or '').strip().replace('♦','◆')
    if not lab:
        tail = heref.split(',')[-1].strip()
        lab = tail
    ordl = re.sub(r'["׳״]','',lab)
    ordl = ordl if re.fullmatch(r'[א-ת]{1,4}', ordl) else None
    m = TOK.match(t)
    base = bs.replace('שולחן ערוך, ','')
    key=(base, bt)
    if not m: res[key]['none']+=1; continue
    hl = m.group('p') or m.group('b') or m.group('c') or m.group('r')
    form = '(x)' if m.group('p') else '[x]' if m.group('b') else '{x}' if m.group('c') else 'x)'
    if ordl == hl: res[key]['match']+=1; forms[key][form]+=1
    else: res[key]['other']+=1
for key in sorted(res):
    r=res[key]; tot=sum(r.values())
    f=' '.join(f'{k}:{v}' for k,v in forms[key].most_common())
    print(f"{key[0]}\t{key[1]}\t{tot}\t{r['match']}\t{r['other']}\t{r['none']}\t{f}")
