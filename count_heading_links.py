# Counts headings that the app links (section_source_links.dart) with the
# current rule and with "cross deeper sub-headings" (#8455).
import re, sys, collections
sys.path.insert(0, '/tmp/lib')
from q import db, text
HEADING = re.compile(r'^(\s*<h([2-6])\b[^>]*>)([\s\S]*)(</h\2>\s*)$', re.I)
NESTED = re.compile(r'<h[1-6]\b', re.I)
LINK = re.compile(r'<a\b', re.I)
TAGS = re.compile(r'<[^>]+>')
def plain(t): return TAGS.sub('', t or '').strip()

books = [r[0] for r in db.execute('select distinct targetBookId from link where baseProvenance=2 and connectionTypeId in (1,2,3,6)')]
src = collections.defaultdict(set)
for b, li in db.execute('select targetBookId, targetLineIndex from link where baseProvenance=2 and connectionTypeId in (1,2,3,6)'):
    src[b].add(li)

def source_line(lines, i, cross):
    m = HEADING.match(lines[i] or '')
    if not m: return None
    level = int(m.group(2))
    for j in range(i + 1, len(lines)):
        t = lines[j] or ''
        if NESTED.search(t):
            h = HEADING.match(t)
            if cross and h and int(h.group(2)) == level + 1 and not NESTED.search(h.group(3)):
                continue
            return None
        if plain(t): return j
    return None

gained = []
old_total = 0
per_book = collections.Counter()
kinds = collections.Counter()
for n, b in enumerate(books):
    rows = db.execute('select l.lineIndex, c.content from line l join line_content c on c.id=l.id where l.bookId=? order by l.lineIndex', (b,)).fetchall()
    lines = [None] * (rows[-1][0] + 1 if rows else 0)
    for i, c in rows: lines[i] = text(c)
    s = src[b]
    for i, t in enumerate(lines):
        if not t or not t.lstrip().lower().startswith('<h'): continue
        m = HEADING.match(t)
        if not m or NESTED.search(m.group(3)) or LINK.search(m.group(3)): continue
        old = source_line(lines, i, False)
        old_ok = old is not None and old in s
        old_total += old_ok
        if old_ok: continue
        new = source_line(lines, i, True)
        if new is not None and new in s:
            crossed = [int(HEADING.match(lines[k]).group(2)) for k in range(i + 1, new) if lines[k] and HEADING.match(lines[k])]
            gained.append((b, i, m.group(2), tuple(crossed), plain(t)[:40], new))
            per_book[b] += 1
            kinds[(int(m.group(2)), tuple(crossed))] += 1
print('books scanned', len(books))
print('headings linked today', old_total)
print('headings that gain a link', len(gained), 'in books', len(per_book))
for k, v in kinds.most_common(15): print('  level %d crossing %s: %d' % (k[0], k[1], v))
titles = dict(db.execute('select id, title from book'))
print('top books:')
for b, v in per_book.most_common(25): print('  %d %s: %d' % (b, titles[b], v))
with open('/tmp/lib/gained.tsv', 'w') as f:
    for g in gained: f.write('%d\t%s\t%d\th%s\t%s\t%s\t%d\n' % (g[0], titles[g[0]], g[1], g[2], ','.join('h%d' % c for c in g[3]), g[4], g[5]))
