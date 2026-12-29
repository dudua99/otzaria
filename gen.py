import sqlite3,sys,random,re
random.seed(29122026)
c=sqlite3.connect(f"file:{sys.argv[1]}?mode=ro",uri=True)
secs={r[0]:r[1] for r in c.execute("select pattern,replacement from book_alias_rule where kind='section'")}
def heb(n):
    ones='אבגדהוזחט'; tens='יכלמנסעפצ'; hund='קרשת'
    s=''
    while n>=400: s+='ת'; n-=400
    if n>=100: s+=hund[n//100-1]; n%=100
    if n==15: return s+'טו'
    if n==16: return s+'טז'
    if n>=10: s+=tens[n//10-1]; n%=10
    if n: s+=ones[n-1]
    return s
def g(abbr):  # with gershayim
    return abbr[:-1]+'"'+abbr[-1]
titles=[r[0] for r in c.execute("select title from book")]
q=set()
secbooks=[(t,s) for t in titles for s in secs if t.endswith(' על '+s) or t.endswith(' על מסכת '+s)]
print('section books',len(secbooks),file=sys.stderr)
abbrs=list(secs.values())
for t,s in secbooks:
    name=t[:t.rindex(' על ')]
    a=secs[s]
    talmud = s in ('בבא קמא','בבא מציעא','בבא בתרא','עבודה זרה','ראש השנה','מועד קטן')
    mx=176 if talmud else 400
    for _ in range(2):
        n=heb(random.randint(2,mx))
        q.add(f'{name} על {g(a)} {n}')               # F1 explicit al
        q.add(f'{name} {g(a)} {"דף" if talmud else "סימן"} {n}')  # F1 explicit marker
        q.add(f'{name} על {s} {random.choice(abbrs)}')     # F2 full name + number = another abbreviation
    q.add(f'{name} {a}')                                 # bare initials, no number
    q.add(f'{name} {g(a)} {random.choice(abbrs)}')        # F3 number equals an abbreviation
# F4 controls: random books without these sections
ctrl=[t for t in titles if not any(s in t for s in secs) and len(t.split())<=5]
for t in random.sample(ctrl,900):
    q.add(f'{t} {heb(random.randint(1,150))}')
    if ' על ' in t: q.add(f'{t} דף {heb(random.randint(2,60))}')
# F5: Tur / SA style queries with section initials as siman-like numbers in other books
for t in random.sample([x for x in titles if x.startswith(('משנה ברורה','ביאור הלכה','מגן אברהם','טורי זהב','באר היטב','כף החיים','ערוך השולחן'))] or titles,min(60,len([x for x in titles if x.startswith(("משנה ברורה","ביאור הלכה","מגן אברהם","טורי זהב","באר היטב","כף החיים","ערוך השולחן"))]))):
    for a in abbrs[:4]: q.add(f'{t} {a}')
q=sorted(q); random.shuffle(q)
open(sys.argv[2],'w').write('\n'.join(q)+'\n')
print(len(q),file=sys.stderr)
