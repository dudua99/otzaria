# טבלת תחילות פרקים: הערות במקור (ספריא) מול הספרייה v44, לכל כרכי חידושי הלכות
import json, pickle, re, glob
rows, DIFF, SRC = pickle.load(open('rows.pkl', 'rb'))
def gem(n):
    out = ''
    for v, ch in [(400,'ת'),(300,'ש'),(200,'ר'),(100,'ק'),(90,'צ'),(80,'פ'),(70,'ע'),(60,'ס'),(50,'נ'),(40,'מ'),(30,'ל'),(20,'כ'),(10,'י'),(9,'ט'),(8,'ח'),(7,'ז'),(6,'ו'),(5,'ה'),(4,'ד'),(3,'ג'),(2,'ב'),(1,'א')]:
        while n >= v: out += ch; n -= v
    return out.replace('יה','טו').replace('יו','טז')
def amud_idx(s):  # '61b' -> index
    m = re.match(r'(\d+)([ab])', s); return (int(m.group(1)) - 1) * 2 + (m.group(2) == 'b')
def key(i): return (gem(i // 2 + 1), '.:'[i % 2])
def label(i): return f"{gem(i//2+1)}{'.:'[i%2]}"
out = [('כרך', 'ספר בספרייה', 'פרק', 'תחילת הפרק', 'הערות בעמוד הפתיחה: מקור', 'הספרייה', 'עמוד ההערה הראשונה מהפתיחה והלאה', 'מילים ראשונות', 'סימן')]
gaps = 0
for title, (bid, src, lib) in SRC.items():
    tr = title.replace('Chidushei Halachot on ', '').split(';')[0]
    sch = json.load(open(f'/root/w/lib44/schemas/{tr.replace(" ", "_")}.json'))
    nodes = sch.get('alts', {}).get('Chapters', {}).get('nodes', [])
    for n, node in enumerate(nodes, 1):
        wr = node['wholeRef'].split(' ')[-1].split('-')[0]
        a = amud_idx(wr)
        s_cnt = len(src.get(key(a), [])); l_cnt = len(lib.get(key(a), []))
        j = a
        while j < a + 40 and key(j) not in src: j += 1
        first = src.get(key(j), [''])[0] if key(j) in src else ''
        words = ' '.join(first.split()[:4])
        sign = ''
        # הערה ראשונה בעמוד הפתיחה או בעמוד שאחריו שפותחת ב"בא"ד" (באותו
        # דיבור): ההערה שפותחת את הדיבור אינה לפניה בעמוד.
        hits = [label(x) for x in (a, a + 1) if src.get(key(x), [''])[0].startswith('בא"ד')]
        if hits:
            sign = 'בא"ד בלי ראש ב-' + ','.join(hits)
            gaps += 1
        out.append((title.replace('Chidushei Halachot on ', ''), bid, n, f'{wr} ({label(a)})', s_cnt, l_cnt, label(j) if key(j) in src else '-', words, sign))
with open('TABLE.tsv', 'w', encoding='utf-8') as f:
    for r in out: f.write('\t'.join(map(str, r)) + '\n')
allb = sum(1 for t,(b,sr,lb) in SRC.items() for k,v in sr.items() if v[0].startswith('בא"ד'))
print('amudim in all volumes whose first comment starts with בא"ד:', allb, 'of', sum(len(v[1]) for v in SRC.values()))
print(len(out) - 1, 'chapters;', sum(1 for r in out[1:] if r[4] != r[5]), 'start amudim where src != lib;', gaps, 'start with בא"ד')
for r in out[1:]:
    if r[8]: print(r)
