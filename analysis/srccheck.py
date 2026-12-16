import json, csv, random, re, sys, os, glob
root = sys.argv[1]; bt = sys.argv[2]
rows = [r for r in csv.reader(open(bt, encoding='utf-8'), delimiter='\t')][1:]
rows = [r for r in rows if r[2] != '-']
random.seed(7556)
pick = random.sample([r for r in rows if r[0] not in ('Teshuvot Rashi',)], 10)
idx = {}
for p in glob.glob(f'{root}/json/**/merged.json', recursive=True):
    idx[os.path.basename(os.path.dirname(p))] = p
lab = re.compile(r'^\s*(?:<[^>]+>\s*)*[\(\[]([א-ת]{1,4}["\'״׳]?[א-ת]?)[\)\]]')
TAG = re.compile(r'<[^>]+>')
print("sefaria_title\the_title\tversionTitle\tresponsa\tmulti_paragraph_responsa\tparagraphs\tparagraphs_opening_with_(label)\tlabel_equals_paragraph_letter\tfirst_paragraphs_opening_with_label\texample_2nd_paragraph_start")
def gem(n):
    o='';
    for v,c in [(400,'ת'),(300,'ש'),(200,'ר'),(100,'ק'),(90,'צ'),(80,'פ'),(70,'ע'),(60,'ס'),(50,'נ'),(40,'מ'),(30,'ל'),(20,'כ'),(10,'י'),(9,'ט'),(8,'ח'),(7,'ז'),(6,'ו'),(5,'ה'),(4,'ד'),(3,'ג'),(2,'ב'),(1,'א')]:
        while n>=v: o+=c; n-=v
    return o.replace('יה','טו').replace('יו','טז')
for r in pick:
    p = idx.get(r[0])
    if not p: print(r[0], 'MISSING'); continue
    d = json.load(open(p, encoding='utf-8'))
    t = d['text']
    def leaves(x):
        if isinstance(x, list) and x and all(isinstance(y, str) for y in x): yield x
        elif isinstance(x, list):
            for y in x: yield from leaves(y)
        elif isinstance(x, dict):
            for y in x.values(): yield from leaves(y)
    resp = [l for l in leaves(t) if any(s.strip() for s in l)]
    multi = [l for l in resp if sum(1 for s in l if s.strip()) > 1]
    paras = sum(len(l) for l in resp)
    opening = eq = first = 0; ex = ''
    for l in resp:
        for i, s in enumerate(l):
            m = lab.match(s)
            if m:
                opening += 1
                if i == 0: first += 1
                if m.group(1).replace('"','').replace("'",'') == gem(i+1): eq += 1
        if len(l) > 1 and not ex: ex = TAG.sub('', l[1])[:40]
    print(f"{r[0]}\t{r[1]}\t{'; '.join(v[0] for v in d.get('versions',[]))[:90]}\t{len(resp)}\t{len(multi)}\t{paras}\t{opening}\t{eq}\t{first}\t{ex}")
