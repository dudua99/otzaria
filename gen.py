import sqlite3, re, random, collections
random.seed(8138)
db=sqlite3.connect('file:/root/.cache/otzaria-real-library/v44-20261218123905/books/seforim.db?mode=ro',uri=True)
titles=[r[0] for r in db.execute('select title from book')]
T={'ברכות':None,'שבת':None,'עירובין':None,'פסחים':None,'ראש השנה':'ר"ה','יומא':None,'סוכה':None,'ביצה':None,'תענית':None,'מגילה':None,'מועד קטן':'מו"ק','חגיגה':None,'יבמות':None,'כתובות':None,'נדרים':None,'נזיר':None,'סוטה':None,'גיטין':None,'קידושין':None,'בבא קמא':'ב"ק','בבא מציעא':'ב"מ','בבא בתרא':'ב"ב','סנהדרין':None,'מכות':None,'שבועות':None,'עבודה זרה':'ע"ז','הוריות':None,'זבחים':None,'מנחות':None,'חולין':None,'בכורות':None,'ערכין':None,'תמורה':None,'כריתות':None,'מעילה':None,'נדה':None}
pat=re.compile(r'^(.+?) על (?:מסכת )?(%s)$' % '|'.join(sorted(T,key=len,reverse=True)))
byauthor=collections.defaultdict(list)
for t in titles:
    m=pat.match(t)
    if m: byauthor[m.group(1)].append((m.group(2),t))
dafs=['ב','ה','ט','יג','כא','לב','מו','נח','סג','עז','צא','קב','קיח']
qs=[]; exp={}
def add(q,e):
    if q not in exp: qs.append(q); exp[q]=e
for a,lst in sorted(byauthor.items()):
    if len({x[0] for x in lst})<2: continue
    for tr,t in lst:
        ini=T[tr]
        if ini:
            plain=ini.replace('"','')
            d=random.choice(dafs)
            add(f'{a} {ini}',t); add(f'{a} {plain}',t); add(f'{a} {ini} {d}',t); add(f'{a} {plain} {d}',t); add(f'{a} {plain} דף {d}',t)
        else:
            if random.random()<0.25:
                d=random.choice(dafs); add(f'{a} {tr} {d}',t)
extra=['שו"ע או"ח שע','שולחן ערוך אורח חיים שע','שו"ע יו"ד קב','שלחן ערוך חושן משפט רה','שו"ע אה"ע עז','טור יו"ד קב','טור או"ח רה','טור חו"מ עז','טור אבן העזר בב','ירושלמי ב"ק פרק ב','ירושלמי בבא קמא ב','ירושלמי ע"ז פרק א הלכה א','ירושלמי ב"ב פרק ב הלכה ג','ירושלמי ר"ה','ירושלמי מו"ק ג','משנה ברורה קב','משנה ברורה בק','מ"ב רה','רמב"ם הלכות שבת עז','ב"ק קב','ב"מ רה','ע"ז עז','בבא קמא קב','רשב"א ב"ק','ריטב"א ע"ז','מאירי שבת עז','מרדכי עירובין עז','פסקי תוספות ע"ז עז','יונה ע"ז','פרדס רימונים ע"ז עז','שיעורי רבי דוד פוברסקי ב"ק','חידושי רבי עקיבא איגר ע"ז','מהר"ם חריף ב"ק','ערוך השולחן חו"מ רה','ש"ך יו"ד קב','ט"ז או"ח רה','מגן אברהם רה','ביאור הלכה שע','קצות החושן רה','נתיבות המשפט עז','שו"ת רעק"א קב','תוספות ב"ק קב','רש"י ב"מ עז','גמרא ב"ב קב','רי"ף ב"ק','רא"ש ב"מ','תוספות רי"ד ב"ב','ר"ן נדרים עז','חזון איש ב"ק','אבי עזרי ב"ק','שערי יושר','קהלות יעקב ב"ק','ברכת שמואל ב"ק','חידושי הגר"ח ב"ק','אור שמח ב"מ','מנחת חינוך רה','שטמ"ק ב"ק','שיטה מקובצת ב"מ קב','פני יהושע ב"ק','מהרש"א ב"מ','מהרש"ל ב"ק','בית יוסף יו"ד קב','ב"ח או"ח רה','דרישה חו"מ עז','פרישה יו"ד']
for q in extra: add(q,'')
open('/tmp/w/q/q.txt','w').write('\n'.join(qs)+'\n')
open('/tmp/w/q/exp.tsv','w').write(''.join(f'{q}\t{e}\n' for q,e in exp.items()))
print(len(qs), sum(1 for a,l in byauthor.items() if len({x[0] for x in l})>=2))
