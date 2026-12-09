import sqlite3, re, json, collections, zstandard
db = sqlite3.connect('file:/root/lib42/seforim.db?mode=ro', uri=True)
d = zstandard.ZstdCompressionDict(db.execute('select dict from zstd_dict').fetchone()[0]); dec = zstandard.ZstdDecompressor(dict_data=d)
H = re.compile(r'<h[1-6](?:\s|>)', re.I); TAG = re.compile(r'<[^>]+>'); NK = re.compile('[֑-ׇ]')
MISH = re.compile(r'^\s*(?:מתני|משנה\s*:)')
import html
out = []; tot = collections.Counter()
for bid, title in db.execute("select id,title from book where title in ('חברותא על ברכות','חברותא על גיטין') order by title").fetchall():
    lines = []
    for lid, idx, c in db.execute('select l.id,l.lineIndex,c.content from line l left join line_content c on c.id=l.id where l.bookId=? order by l.lineIndex', (bid,)):
        t = dec.decompress(c).decode() if isinstance(c, bytes) else (c or '')
        plain = NK.sub('', html.unescape(TAG.sub('', t)))
        lines.append((lid, idx, bool(H.search(t)) or bool(MISH.search(plain)), not plain.strip()))
    links = collections.defaultdict(list)
    for tl, lk, sl in db.execute("select l.targetLineId,l.id,l.sourceLineId from link l join connection_type ct on ct.id=l.connectionTypeId where l.targetBookId=? and ct.name='COMMENTARY'", (bid,)):
        links[tl].append((lk, sl))
    covered = set(r[0] for r in db.execute("select c.lineId from link_coverage c join line ln on ln.id=c.lineId join link l on l.id=c.linkId join connection_type ct on ct.id=l.connectionTypeId where ln.bookId=? and ct.name!='LINKER'", (bid,)))
    ranged = set(r[0] for r in db.execute("select r.linkId from link_range r join link l on l.id=r.linkId where l.targetBookId=? and r.side=1", (bid,)))
    linked = lambda x: x[0] in links or x[0] in covered
    c = collections.Counter(); i = 0; n = len(lines)
    while i < n:
        if linked(lines[i]): i += 1; continue
        j = i
        while j < n and not linked(lines[j]): j += 1
        run = lines[i:j]; content = sum(1 for r in run if not r[2] and not r[3])
        b = links.get(lines[i-1][0]) if i > 0 else None; a = links.get(lines[j][0]) if j < n else None
        if i == 0 or j == n: k = 'edge'
        elif b is None or a is None: k = 'covered_neighbour'
        elif set(x[1] for x in b) != set(x[1] for x in a): k = 'different'
        elif any(r[2] for r in run): k = 'heading_or_mishnah'
        elif any(x[0] in ranged for x in b): k = 'has_range'
        else: k = 'extended'
        if 3810 <= lines[i][1] <= 3820 and title.endswith('ברכות'): print('RUN', title, [r[1] for r in run], [r[0] for r in run], k)
        c['runs_'+k] += 1; c['lines_'+k] += len(run); c['content_'+k] += content
        i = j
    out.append((title, dict(c))); tot.update(c)
json.dump({'per': out, 'tot': dict(tot)}, open('/tmp/a6975/final.json', 'w'), ensure_ascii=False)
print(json.dumps(out, ensure_ascii=False)); print(json.dumps(dict(tot), ensure_ascii=False, sort_keys=True))
