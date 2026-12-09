# Independent re-implementation of extendHavroutaSandwichRuns (Kotlin, patch 2/2) over the final v42 DB, read-only.
import sqlite3, re, sys, collections, html
import zstandard
db = sqlite3.connect('file:%s?mode=ro' % sys.argv[1], uri=True)
dic = zstandard.ZstdCompressionDict(db.execute('select dict from zstd_dict').fetchone()[0])
dec = zstandard.ZstdDecompressor(dict_data=dic)
HEAD = re.compile(r'<h[1-6](?:\s|>)', re.I)
MISH = re.compile(r'^\s*(?:מתני|משנה\s*:)')
NIQ = re.compile('[֑-ׇ]')
def text(c):
    if c is None: return ''
    if isinstance(c, bytes):
        try: return dec.decompress(c).decode()
        except Exception: return c.decode('utf-8', 'replace')
    return c
def plain(t):  # rough Jsoup text(): drop tags, unescape, collapse ws
    return re.sub(r'\s+', ' ', html.unescape(re.sub(r'<[^>]+>', ' ', t))).strip()
tot = collections.Counter(); per = {}; examples = []
for bid, title in db.execute("select id,title from book where title like 'חברותא על %' order by id").fetchall():
    rows = db.execute('select l.id,l.lineIndex,c.content from line l left join line_content c on c.id=l.id where l.bookId=? order by l.lineIndex', (bid,)).fetchall()
    lines = []
    for lid, idx, c in rows:
        t = text(c); p = NIQ.sub('', plain(t))
        lines.append((lid, idx, bool(HEAD.search(t)) or bool(MISH.search(p)), p))
    links = collections.defaultdict(list)
    for tl, lk, sl in db.execute("select l.targetLineId,l.id,l.sourceLineId from link l join connection_type ct on ct.id=l.connectionTypeId where l.targetBookId=? and ct.name='COMMENTARY'", (bid,)):
        links[tl].append((lk, sl))
    covered = {r[0] for r in db.execute("select c.lineId from link_coverage c join line ln on ln.id=c.lineId join link l on l.id=c.linkId join connection_type ct on ct.id=l.connectionTypeId where ln.bookId=? and ct.name!='LINKER'", (bid,))}
    ranged = {r[0] for r in db.execute("select r.linkId from link_range r join link l on l.id=r.linkId where l.targetBookId=? and r.side=1", (bid,))}
    linked = lambda x: x[0] in links or x[0] in covered
    c = collections.Counter(); i = 0; n = len(lines)
    while i < n:
        if linked(lines[i]): i += 1; continue
        j = i
        while j < n and not linked(lines[j]): j += 1
        run = lines[i:j]
        before = links.get(lines[i-1][0]) if i > 0 else None
        after = links.get(lines[j][0]) if j < n else None
        same = before is not None and after is not None and {x[1] for x in before} == {x[1] for x in after}
        ok = same and not any(r[2] for r in run) and not any(x[0] in ranged for x in before)
        if ok:
            k = 'extended'
            examples.append((title, lines[i-1][0], run[0][0], run[-1][0], lines[j][0], before[0][1], [r[3][:70] for r in run[:2]]))
        elif i == 0 or j == n: k = 'edge'
        elif not same: k = 'different_or_unlinked_neighbour'
        elif any(r[2] for r in run): k = 'heading_or_mishnah'
        else: k = 'has_range'
        content = sum(1 for r in run if not r[2] and r[3].strip())
        c['runs_' + k] += 1; c['lines_' + k] += len(run); c['content_' + k] += content
        c['ranges_inserted'] += len(before) if ok else 0
        c['coverage_inserted'] += len(before) * len(run) if ok else 0
        i = j
    per[title] = c; tot.update(c)
for k in sorted(tot): print(k, tot[k])
print('unlinked content lines total', sum(v for k, v in tot.items() if k.startswith('content_')))
import json, random
random.seed(6604)
json.dump({'tot': tot, 'per': per}, open('/tmp/q/m/remeasure.json', 'w'), ensure_ascii=False, default=dict)
ex = [e for e in examples if e[0] == 'חברותא על יבמות' and e[2] <= 99999999]
print('yevamot example runs containing 15632:', [e[:6] for e in examples if e[0]=='חברותא על יבמות'][:0])
json.dump(examples, open('/tmp/q/m/examples.json', 'w'), ensure_ascii=False)
