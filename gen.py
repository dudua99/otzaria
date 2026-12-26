import sqlite3, random, re, collections
random.seed(8276)
c=sqlite3.connect('file:/tmp/v44/seforim.db?mode=ro',uri=True)
titles=[r[0] for r in c.execute('select title from book')]
tract=collections.defaultdict(set)  # tractate -> commentator prefixes
for t in titles:
    m=re.match(r'^(.+?) על (?:מסכת|משנה) (\S+ \S+(?: \S+)?)$',t)
    if m: tract[m.group(2)].add(m.group(1))
multi={k:v for k,v in tract.items() if len(k.split())>=2 and not k.startswith(('תורה','מסכת','ספר'))}
def ini(name):
    w=name.split(); s=''.join(x[0] for x in w)
    return s[:-1]+'"'+s[-1]
dafs=['ב','ג','ה','ז','י','יב','טו','כ','כא','ל','לג','מ','מה','נ','נב','ס','סא','ע','עא','פ','פח','צ','צה','ק','קב','קטז','קנ']
heb=['ע"א','ע"ב','.',':','']
qs=set()
for name,coms in multi.items():
    i=ini(name); bare=i.replace('"','')
    coms=sorted(coms)
    others=[x for x in coms if x not in ('תוספות','רש"י','רשב"א','ריטב"א','מאירי','רי"ף','רמב"ן','רא"ש','רעק"א','חידושי רעק"א','מהרש"א','פני יהושע','שיטה מקובצת','יד רמה','רבנו גרשום')]
    for com in random.sample(others,min(6,len(others)))+random.sample(coms,min(2,len(coms))):
        short=com.split(' ')[0] if len(com.split())>2 else com
        d=random.choice(dafs); h=random.choice(heb)
        qs.add(f'{com} {i} {d}{h if h in ".:" else ""}'.strip())
        qs.add(f'{short} {bare} {random.choice(dafs)}')
        qs.add(f'{i} {random.choice(dafs)} {com}')
    for d in random.sample(dafs,4):
        qs.add(f'{i} דף {d} עמוד ב'); qs.add(f'{bare} {d}:')
    qs.add(f'ירושלמי {i} פרק ב הלכה ג'); qs.add(f'משנה {i} פרק ג משנה ד'); qs.add(f'תוספתא {i} פרק ב')
    qs.add(f'רמב"ם {i}'); qs.add(f'{i} פרק ב'); qs.add(f'{i} פ"ג')
# collisions: words that start with initials letters
for w in ['בבל','בבלי','בבא','בקשה','במדבר','במדבר רבה ב','ברכות ה','עזרא ז','עזרא ח ה','רות ב','ראש','ראש השנה','ראשית חכמה','מועד','מועדים וזמנים ב','טבול','עבודה','עבודת הקודש','בית יוסף','באר היטב ב','בן איש חי','רבינו בחיי ב','ספר הבהיר','עזר מקודש','אבן עזר ב','ערוך השלחן','מגן אברהם רה','משנה ברורה רה','שו"ע או"ח רה','טור יו"ד רה','רמב"ם הלכות עבודה זרה ב','הלכות עבודת כוכבים ג','בבא קמא','בבא בתרא נב','ב"ב','ע"ז','ר"ה','מו"ק','ב"ק','ב"מ','ט"י','מו"ק ה','תוספות יום טוב ב"ב ב','ר"ן ע"ז','ר"ן נדרים ב','ר"ה ט"ז','שבת ב"ב']:
    qs.add(w)
for t in random.sample(titles,150):
    qs.add(t); qs.add(t+' '+random.choice(dafs))
qs=sorted(qs)
open('/tmp/myfv/queries.txt','w').write('\n'.join(qs)+'\n')
print(len(qs), len(multi), sorted(multi)[:40])
