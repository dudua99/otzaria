import re
def rd(p):
    try: return [l.rstrip('\n').split('\t') for l in open(p,encoding='utf-8')]
    except FileNotFoundError: return []
def probes(s):
    d={}
    for part in s.split(' ; '):
        w=part.split()
        if not w: continue
        pre=w[0] if w[0] in ('worker','engine') else ''
        for k,v in re.findall(r'(\w+)=([-\d.]+)',part): d[pre+':'+k]=v
    return d
L=lambda x:'ללא' if x=='100000000' else x
out=[]
out.append(['# A','התפלגות: אחוז הזוגות (ספר, שאילתה) עם הופעות שנכנסים בתקרה; חיפוש פשוט, ברירת המחדל (לא מילים שלמות), כל 8,372 ספרי v44, 40 שאילתות'])
out+=rd('/tmp/w/A/TABLE_A.tsv')
out.append([])
out.append(['# B','מסלול ה-worker (חיפוש פשוט, ברירת המחדל) דרך TextBookSearchView האמיתי, ספר אמיתי; JIT של flutter test; המקום הפתוח באמצע הספר'])
out.append(['מעבד','תקרה','ספר','שאילתה','הופעות ברשימה','שורות ברשימה','עד הרשימה (פתיחה) ms','הקלדת אות בזמן ריצה, עד הרשימה ms','הפריים הארוך ביותר בהקלדה (חם) ms','גלילה לסוף ms','RSS אחרי הרשימה MB (פתיחה)','סריקה ב-worker ms','העברה ms','פענוח ms','apply ms','קיבוץ ms'])
rows={}
def add(path,cpu,worker_only=True):
    for c in rd(path):
        if len(c)<15: continue
        lim,book,kind,q,pth,mode=c[:6]
        if pth!='worker': continue
        key=(cpu,L(lim),book,q)
        r=rows.setdefault(key,{})
        p=probes(c[14])
        if mode=='open':
            r.update(n=p.get(':n',p.get('worker:n','')),items=c[8],first=c[6],maxp=c[7],scroll=c[10],rss=c[9],scan=p.get('worker:scanMs',''),tr=p.get('worker:transferMs',''),dec=p.get('worker:decodeMs',''),ap=p.get(':applyMs',''),gr=p.get(':groupMs',''))
        else:
            r['type']=c[6]; r['maxp']=str(max(float(r.get('maxp','0') or 0), 0)) if False else r.get('maxp','')
            r['maxp_type']=c[7]
for p,cpu in [('/tmp/w/B/normal.tsv','4'),('/tmp/w/B/x-normal.tsv','4')]: add(p,cpu)
for p in ['/tmp/w/B/weak.tsv','/tmp/w/B/weak2.tsv','/tmp/w/B/x-weak.tsv']:
    for c in rd(p):
        if len(c)>=15 and not (p.endswith('weak.tsv') and c[0]=='100000000' and 'weak2' not in p and 'x-' not in p): pass
    add(p,'2')
order=['1000','3000','5000','10000','ללא']
for key in sorted(rows,key=lambda k:(k[0]!='4',k[2],k[3],order.index(k[1]))):
    r=rows[key]
    if 'first' not in r: continue
    out.append(['4 ליבות' if key[0]=='4' else '2 ליבות (taskset)',key[1],key[2],key[3],r.get('n',''),r.get('items',''),r.get('first',''),r.get('type',''),r.get('maxp_type',''),r.get('scroll',''),r.get('rss',''),r.get('scan',''),r.get('tr',''),r.get('dec',''),r.get('ap',''),r.get('gr','')])
out.append([])
out.append(['# C1','worker מחוץ ל-widget test (שעון אמיתי, test רגיל): איפה הזמן; warm = השורות הנקיות כבר במטמון ה-worker'])
out.append(['תקרה','ספר','שאילתה','ריצה','הופעות','סה"כ ms','תווי snippet+כתובת','סריקה ב-worker ms','העברה ל-UI ms','פענוח ב-UI ms'])
for c in rd('/tmp/w/B/parts.tsv'):
    p=probes(c[7]); out.append([L(c[0]),c[1],c[2],c[3],c[4],c[5],c[6],p.get('worker:scanMs',''),p.get('worker:transferMs',''),p.get('worker:decodeMs','')])
out.append([])
out.append(['# C2','מסלול המנוע: searchExact של המנוע על האינדקס האמיתי, אותה בקשה של החלונית (הספר, טווח שורות, סדר הספר), נמדד ישירות (ראו VERDICT); חם; around = חלון ה-PR (ספירה לפני השורה + סה"כ + עמוד); חסימת UI = הפער הגדול ביותר בטיימר של 1ms על ה-isolate הקורא'])
out.append(['מעבד','תקרה','ספר','שאילתה','תוצאות','שליפה ראשונה ms','תוצאות בחלון','חלון סביב המקום ms','מיון ms','תווי טקסט+כתובת','חסימת ה-isolate הקורא ms'])
gap={}
for c in rd('/tmp/w/B/engine-gap.tsv'):
    if c[3]=='warm': gap[(c[0],c[1],c[2])]=c[12]
for p,cpu in [('/tmp/w/B/engine.tsv','4 ליבות'),('/tmp/w/B/engine-weak.tsv','2 ליבות (taskset)')]:
    for c in rd(p):
        if c[3]!='warm': continue
        out.append([cpu,c[0],c[1],c[2],c[4],c[5],c[6],c[7],c[8],c[9],gap.get((c[0],c[1],c[2]),'') if cpu=='4 ליבות' else ''])
open('/tmp/w/out/TABLE.tsv','w',encoding='utf-8').write('\n'.join('\t'.join(map(str,r)) for r in out)+'\n')
print(len(out))
